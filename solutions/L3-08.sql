-- ============================================================
-- L3-08 逾期发票清单与账龄分档
-- 业务域：财务    难度：L3    建议用时：45 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 只取还有欠款的发票（已收 < 金额）。
--   2. 输出：发票号、客户、关联订单（可能为空）、逾期天数、账龄区间、未收金额。
--   3. 账龄区间：未到期 / 1-30天 / 31-60天 / 61-90天 / 90天以上。
--   4. 按逾期天数降序取 20 行。
--
-- 口径说明：只取还有欠款的发票（received_amount < amount），包含未到期与逾期发票；
--          逾期天数 = DATEDIFF('2025-12-31', due_date)，0 或负数归为未到期；
--          账龄分档按 CASE 顺序判断：<= 0 未到期、1-30 天、31-60 天、61-90 天、90 天以上；
--          关联订单用 LEFT JOIN，允许为空（无关联订单时返回 NULL）；
--          未收金额 = 发票金额 - 已收金额，保留 2 位；按逾期天数降序取前 20，并列按发票号升序。
-- 复核结果：通过（20 行 × 6 列）。
-- ============================================================

USE erp;

SELECT ai.ar_no                            AS '发票号',
       c.cust_name                         AS '客户',
       so.so_no                            AS '关联订单',
       DATEDIFF('2025-12-31', ai.due_date) AS '逾期天数',
       CASE
           WHEN DATEDIFF('2025-12-31', ai.due_date) <= 0 THEN '未到期'
           WHEN DATEDIFF('2025-12-31', ai.due_date) <= 30 THEN '1-30天'
           WHEN DATEDIFF('2025-12-31', ai.due_date) <= 60 THEN '31-60天'
           WHEN DATEDIFF('2025-12-31', ai.due_date) <= 90 THEN '61-90天'
           ELSE '90天以上'
       END                                 AS '账龄区间',
       ROUND(ai.amount - ai.received_amount, 2) AS '未收金额'
FROM ar_invoice AS ai
JOIN customer AS c ON c.cust_id = ai.cust_id
LEFT JOIN sales_order AS so ON so.so_id = ai.so_id
WHERE ai.received_amount < ai.amount
ORDER BY DATEDIFF('2025-12-31', ai.due_date) DESC, ai.ar_no ASC
LIMIT 20;
