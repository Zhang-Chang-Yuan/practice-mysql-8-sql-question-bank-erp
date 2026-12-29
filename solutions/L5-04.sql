-- ============================================================
-- L5-04 供应商准时交付率
-- 业务域：ERP    难度：L5    建议用时：70 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 只统计 已收货 的采购单。
--   2. 准时定义：实际收货日 ≤ 承诺交期。
--   3. 按供应商输出：收货单数、准时单数、准时率、平均偏差天数、最大延期天数。
--   4. 按准时率升序（最差在前）。
--
-- 口径说明：只统计状态为 已收货 且实际收货日非空的采购单；
--          准时定义：实际收货日 ≤ 承诺交期；准时率按采购单数计算，保留 2 位；
--          平均偏差天数 = AVG(DATEDIFF(receive_date, promise_date))，负数表示提前收货；
--          最大延期天数只取延期单据的最大值，全部准时则为 0；
--          按准时率升序（最差在前），并列按供应商编码升序。
-- 复核结果：通过（11 行 × 7 列）。
-- ============================================================

USE erp;

SELECT s.sup_code AS '供应商编码',
       s.sup_name AS '供应商',
       COUNT(*) AS '收货单数',
       SUM(CASE WHEN po.receive_date <= po.promise_date THEN 1 ELSE 0 END) AS '准时单数',
       ROUND(
           SUM(CASE WHEN po.receive_date <= po.promise_date THEN 1 ELSE 0 END)
           / NULLIF(COUNT(*), 0) * 100,
           2
       ) AS '准时率',
       ROUND(AVG(DATEDIFF(po.receive_date, po.promise_date)), 2) AS '平均偏差天数',
       MAX(CASE
               WHEN po.receive_date > po.promise_date
                   THEN DATEDIFF(po.receive_date, po.promise_date)
               ELSE 0
           END) AS '最大延期天数'
FROM purchase_order AS po
JOIN supplier AS s ON s.sup_id = po.sup_id
WHERE po.status = '已收货'
  AND po.receive_date IS NOT NULL
GROUP BY po.sup_id, s.sup_code, s.sup_name
ORDER BY 准时率 ASC, s.sup_code ASC;
