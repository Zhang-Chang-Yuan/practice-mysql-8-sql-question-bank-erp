-- ============================================================
-- L4-01 每个区域销售额 Top2 客户
-- 业务域：BI    难度：L4    建议用时：55 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 先按客户汇总 2025 年销售额（排除已取消订单）。
--   2. 用 ROW_NUMBER() 在每个区域内按销售额降序编号。
--   3. 输出：区域、客户、销售额、区域内排名，只保留排名 ≤ 2。
--
-- 口径说明：先按客户汇总 2025 年销售额（排除已取消订单），金额保留 2 位；
--          用 ROW_NUMBER() 在每个区域内按销售额降序编号，销售额并列时按客户编码升序保证确定性；
--          只保留区域内排名 ≤ 2 的客户，按区域、区域内排名升序输出。
-- 复核结果：通过（10 行 × 4 列）。
-- ============================================================

USE erp;

WITH cust_sales AS (
    SELECT c.region,
           c.cust_code,
           c.cust_name,
           ROUND(SUM(soi.qty * soi.unit_price * (1 - soi.discount_rate)), 2) AS 销售额
    FROM sales_order AS so
    JOIN customer AS c ON c.cust_id = so.cust_id
    JOIN sales_order_item AS soi ON soi.so_id = so.so_id
    WHERE so.status <> '已取消'
      AND YEAR(so.order_date) = 2025
    GROUP BY c.cust_id, c.cust_code, c.cust_name, c.region
),
ranked AS (
    SELECT region,
           cust_name,
           销售额,
           ROW_NUMBER() OVER (
               PARTITION BY region
               ORDER BY 销售额 DESC, cust_code ASC
           ) AS rn
    FROM cust_sales
)
SELECT region    AS '区域',
       cust_name AS '客户',
       销售额    AS '销售额',
       rn        AS '区域内排名'
FROM ranked
WHERE rn <= 2
ORDER BY region ASC, rn ASC;
