-- ============================================================
-- L3-04 有逾期欠款的客户（EXISTS + 标量子查询）
-- 业务域：财务    难度：L3    建议用时：45 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 逾期定义：due_date < 2025-12-31 且 已收 < 金额。
--   2. 用 EXISTS 筛出至少有一张逾期发票的客户。
--   3. 同时用相关标量子查询输出：逾期发票数、逾期未收金额。
--   4. 按逾期金额降序。
--
-- 口径说明：逾期定义 = due_date < '2025-12-31' 且 received_amount < amount（基准日 2025-12-31）；
--          EXISTS 用于筛出至少有一张逾期发票的客户；
--          两个相关标量子查询分别输出该客户的逾期发票数与逾期未收金额；
--          按逾期未收金额降序，并列按客户编码升序。
-- 复核结果：通过（14 行 × 4 列）。
-- ============================================================

USE erp;

SELECT c.cust_code AS '客户编码',
       c.cust_name AS '客户名称',
       (SELECT COUNT(*)
        FROM ar_invoice AS ai
        WHERE ai.cust_id = c.cust_id
          AND ai.due_date < '2025-12-31'
          AND ai.received_amount < ai.amount) AS '逾期发票数',
       (SELECT ROUND(SUM(ai.amount - ai.received_amount), 2)
        FROM ar_invoice AS ai
        WHERE ai.cust_id = c.cust_id
          AND ai.due_date < '2025-12-31'
          AND ai.received_amount < ai.amount) AS '逾期未收金额'
FROM customer AS c
WHERE EXISTS (
    SELECT 1
    FROM ar_invoice AS ai
    WHERE ai.cust_id = c.cust_id
      AND ai.due_date < '2025-12-31'
      AND ai.received_amount < ai.amount
)
ORDER BY 逾期未收金额 DESC, c.cust_code ASC;
