-- ============================================================
-- L5-07 客户 RFM 分层
-- 业务域：BI    难度：L5    建议用时：70 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 以 2025-12-31 为基准：R = 最近一次下单距今天数，F = 订单数，M = 累计销售额。
--   2. 输出：客户、R、F、M、客户分层、金额排名。
--   3. 分层规则：R≤30 且 F≥4 → 核心客户；R≤60 → 活跃客户；F≥3 → 沉睡高频；其余 → 一般客户。
--   4. 按 M 降序。
--
-- 口径说明：以 2025-12-31 为基准，仅统计 2025 年未取消订单；
--          R = DATEDIFF('2025-12-31', 最近一次下单日期)，F = 订单数，M = 累计销售额（保留 2 位）；
--          分层按 CASE 顺序短路：R≤30 且 F≥4 → 核心客户；否则 R≤60 → 活跃客户；
--          否则 F≥3 → 沉睡高频；其余 → 一般客户；
--          金额排名用 RANK() 按 M 降序，输出按 M 降序排列（并列按客户名升序）。
-- 复核结果：通过（20 行 × 6 列）。
-- ============================================================

USE erp;

WITH rfm AS (
    SELECT c.cust_id,
           c.cust_name,
           DATEDIFF('2025-12-31', MAX(so.order_date)) AS recency,
           COUNT(DISTINCT so.so_id) AS frequency,
           ROUND(SUM(soi.qty * soi.unit_price * (1 - soi.discount_rate)), 2) AS monetary
    FROM customer AS c
    JOIN sales_order AS so
      ON so.cust_id = c.cust_id
     AND so.status <> '已取消'
     AND so.order_date >= '2025-01-01'
     AND so.order_date < '2026-01-01'
    JOIN sales_order_item AS soi ON soi.so_id = so.so_id
    GROUP BY c.cust_id, c.cust_name
),
classified AS (
    SELECT rfm.*,
           CASE
               WHEN recency <= 30 AND frequency >= 4 THEN '核心客户'
               WHEN recency <= 60 THEN '活跃客户'
               WHEN frequency >= 3 THEN '沉睡高频'
               ELSE '一般客户'
           END AS customer_segment,
           RANK() OVER (ORDER BY monetary DESC) AS money_rank
    FROM rfm
)
SELECT cust_name AS '客户',
       recency AS 'R',
       frequency AS 'F',
       monetary AS 'M',
       customer_segment AS '客户分层',
       money_rank AS '金额排名'
FROM classified
ORDER BY monetary DESC, cust_name ASC;
