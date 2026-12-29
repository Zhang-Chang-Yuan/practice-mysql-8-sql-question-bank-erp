-- ============================================================
-- L5-01 应收账款账龄分析（透视）
-- 业务域：财务    难度：L5    建议用时：70 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 基准日 2025-12-31，只统计还有欠款的发票。
--   2. 按客户做行转列：未到期、1-30天、31-60天、61-90天、90天以上、合计。
--   3. 金额保留 2 位，按合计降序取前 12 个客户。
--   4. 用 SUM(CASE WHEN ...) 一次性完成，不要 5 个子查询。
--
-- 口径说明：基准日 2025-12-31，只统计仍有欠款的发票（received_amount < amount）；
--          账龄天数 = DATEDIFF('2025-12-31', due_date)：≤ 0 为未到期，1-30 / 31-60 / 61-90 / >90 分档；
--          按客户用 SUM(CASE WHEN ...) 一次性透视，金额保留 2 位；
--          按合计降序取前 12 个客户，并列时按客户编码升序。
-- 复核结果：通过（12 行 × 7 列）。
-- ============================================================

USE erp;

SELECT c.cust_name AS '客户',
       ROUND(SUM(CASE
                     WHEN DATEDIFF('2025-12-31', ai.due_date) <= 0
                         THEN ai.amount - ai.received_amount
                     ELSE 0
                 END), 2) AS '未到期',
       ROUND(SUM(CASE
                     WHEN DATEDIFF('2025-12-31', ai.due_date) BETWEEN 1 AND 30
                         THEN ai.amount - ai.received_amount
                     ELSE 0
                 END), 2) AS '1-30天',
       ROUND(SUM(CASE
                     WHEN DATEDIFF('2025-12-31', ai.due_date) BETWEEN 31 AND 60
                         THEN ai.amount - ai.received_amount
                     ELSE 0
                 END), 2) AS '31-60天',
       ROUND(SUM(CASE
                     WHEN DATEDIFF('2025-12-31', ai.due_date) BETWEEN 61 AND 90
                         THEN ai.amount - ai.received_amount
                     ELSE 0
                 END), 2) AS '61-90天',
       ROUND(SUM(CASE
                     WHEN DATEDIFF('2025-12-31', ai.due_date) > 90
                         THEN ai.amount - ai.received_amount
                     ELSE 0
                 END), 2) AS '90天以上',
       ROUND(SUM(ai.amount - ai.received_amount), 2) AS '合计'
FROM ar_invoice AS ai
JOIN customer AS c ON c.cust_id = ai.cust_id
WHERE ai.received_amount < ai.amount
GROUP BY ai.cust_id, c.cust_code, c.cust_name
ORDER BY 合计 DESC, c.cust_code ASC
LIMIT 12;
