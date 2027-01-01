-- ============================================================
-- L2-08 装箱数与金额取整
-- 业务域：ERP    难度：L2    建议用时：35 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 只取数量是 20 的整数倍的明细行。
--   2. 输出：物料、销售数量、每箱数量、需要箱数（向上取整）、原价金额、折后金额（2 位）、截断取整、四舍五入到十位。
--   3. 取前 10 行。
--
-- 口径说明：筛选销售明细中数量为 20 的整数倍的行（MOD(qty, 20) = 0）；每箱数量作为分母用 NULLIF 防除零；
--          原价金额 = 数量 × 单价，折后金额 = 数量 × 单价 × (1 - 折扣率) 并保留 2 位；
--          截断取整用 TRUNCATE(x, 0)，四舍五入到十位用 ROUND(x, -1)；
--          题目未指定排序，按明细 ID 升序保证取前 10 行结果稳定可复现。
-- 复核结果：补充除零保护后通过（10 行 × 8 列）。
-- ============================================================

USE erp;

SELECT m.mat_name                                                      AS '物料',
       soi.qty                                                         AS '销售数量',
       m.pack_qty                                                      AS '每箱数量',
       CEIL(soi.qty / NULLIF(m.pack_qty, 0))                           AS '需要箱数',
       ROUND(soi.qty * soi.unit_price, 2)                              AS '原价金额',
       ROUND(soi.qty * soi.unit_price * (1 - soi.discount_rate), 2)    AS '折后金额',
       TRUNCATE(soi.qty * soi.unit_price * (1 - soi.discount_rate), 0) AS '截断取整',
       ROUND(soi.qty * soi.unit_price * (1 - soi.discount_rate), -1)   AS '四舍五入到十位'
FROM sales_order_item AS soi
JOIN material AS m ON m.mat_id = soi.mat_id
WHERE MOD(soi.qty, 20) = 0
ORDER BY soi.soi_id ASC
LIMIT 10;
