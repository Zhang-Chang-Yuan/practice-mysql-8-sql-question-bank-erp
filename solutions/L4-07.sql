-- ============================================================
-- L4-07 Top10 客户及其贡献占比
-- 业务域：BI    难度：L4    建议用时：55 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 先算每个客户的年度销售额（排除已取消订单）。
--   2. 再取 Top10，输出：客户、销售额、占总额比例、累计占比。
--   3. 全程用 CTE 分步，不要嵌套三层子查询。
--
-- 口径说明：先按客户汇总 2025 年销售额（排除已取消订单，含 0 单客户），金额保留 2 位；
--          用单行 total CTE 保存全部客户年度销售额总计，再 CROSS JOIN 到 Top10；
--          占总额比例 = 客户销售额 / 总销售额 × 100；
--          累计占比 = 按销售额降序（并列按客户名升序）的累计销售额 / 总销售额 × 100；
--          全程使用 CTE 分步，未嵌套三层子查询。
-- 复核结果：通过（10 行 × 4 列）。
-- ============================================================

USE erp;

WITH cust_sales AS (
    SELECT c.cust_name AS 客户,
           ROUND(IFNULL(SUM(soi.qty * soi.unit_price * (1 - soi.discount_rate)), 0), 2) AS 销售额
    FROM customer AS c
    LEFT JOIN sales_order AS so
           ON so.cust_id = c.cust_id
          AND so.status <> '已取消'
          AND YEAR(so.order_date) = 2025
    LEFT JOIN sales_order_item AS soi ON soi.so_id = so.so_id
    GROUP BY c.cust_id, c.cust_name
),
total AS (
    SELECT SUM(销售额) AS 总销售额
    FROM cust_sales
),
top10 AS (
    SELECT 客户, 销售额
    FROM cust_sales
    ORDER BY 销售额 DESC, 客户 ASC
    LIMIT 10
)
SELECT t.客户,
       t.销售额,
       ROUND(t.销售额 / NULLIF(tot.总销售额, 0) * 100, 2) AS '占总额比例',
       ROUND(SUM(t.销售额) OVER (ORDER BY t.销售额 DESC, t.客户 ASC)
             / NULLIF(tot.总销售额, 0) * 100, 2) AS '累计占比'
FROM top10 AS t
CROSS JOIN total AS tot
ORDER BY t.销售额 DESC, t.客户 ASC;
