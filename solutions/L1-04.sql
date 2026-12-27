-- ============================================================
-- L1-04 应收账款初筛
-- 业务域：财务    难度：L1    建议用时：25 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 条件：发票金额 > 100000 且 未收金额 > 0。
--   2. 输出：发票号、客户、开票日、到期日、发票金额、已收金额、未收金额。
--   3. 未收金额 = 发票金额 − 已收金额，直接在 SQL 里算出来（不要手工扣）。
--   4. 按未收金额降序，取前 15 条。
--
-- 口径说明：未收金额 = 发票金额 - 已收金额，直接计算不手工扣减；WHERE 中不使用 SELECT 别名；
--          筛选发票金额 > 100000 且未收金额 > 0，按未收金额降序，相同时按发票号升序。
-- 复核结果：通过（15 行 × 7 列）。
-- ============================================================

USE erp;

SELECT ai.ar_no                  AS '发票号',
       c.cust_name               AS '客户',
       ai.invoice_date           AS '开票日',
       ai.due_date               AS '到期日',
       ai.amount                 AS '发票金额',
       ai.received_amount        AS '已收金额',
       ai.amount - ai.received_amount AS '未收金额'
FROM ar_invoice AS ai
JOIN customer AS c ON c.cust_id = ai.cust_id
WHERE ai.amount > 100000
  AND ai.amount - ai.received_amount > 0
ORDER BY ai.amount - ai.received_amount DESC, ai.ar_no ASC
LIMIT 15;
