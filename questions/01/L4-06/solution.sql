-- ============================================================
-- L4-06 客户价值四等分（NTILE）
-- 业务域：BI    难度：L4    建议用时：55 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按客户汇总 2025 年销售额（含 0 单客户）。
--   2. 用 NTILE(4) 按销售额降序分成 4 组。
--   3. 输出：客户、销售额、分位（1 = 最高 25%）。
--   4. 24 个客户应正好每组 6 个。
--
-- 口径说明：以客户表为主表，LEFT JOIN 2025 年未取消销售订单及明细；
--          用 IFNULL(SUM(...), 0) 保证无订单客户销售额为 0.00；
--          NTILE(4) 按销售额降序分成四组，并列时按客户名升序保证确定性；1 为最高 25%；
--          24 个客户按 NTILE 均分为每组 6 个，按销售额降序输出。
-- 复核结果：通过（24 行 × 3 列，四组各 6 人）。
-- ============================================================

USE erp;

WITH customer_sales AS (
    SELECT c.cust_name AS 客户,
           ROUND(IFNULL(SUM(soi.qty * soi.unit_price * (1 - soi.discount_rate)), 0), 2) AS 销售额
    FROM customer AS c
    LEFT JOIN sales_order AS so
           ON so.cust_id = c.cust_id
          AND so.status <> '已取消'
          AND YEAR(so.order_date) = 2025
    LEFT JOIN sales_order_item AS soi ON soi.so_id = so.so_id
    GROUP BY c.cust_id, c.cust_name
)
SELECT 客户,
       销售额,
       NTILE(4) OVER (ORDER BY 销售额 DESC, 客户 ASC) AS '分位'
FROM customer_sales
ORDER BY 销售额 DESC, 客户 ASC;
