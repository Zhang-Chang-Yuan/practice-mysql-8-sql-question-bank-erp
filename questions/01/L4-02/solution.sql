-- ============================================================
-- L4-02 ROW_NUMBER / RANK / DENSE_RANK 三者对比
-- 业务域：BI    难度：L4    建议用时：55 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按客户统计订单数（含 0 单客户）。
--   2. 同时输出三种排名：行号、RANK、DENSE_RANK，都按订单数降序。
--   3. 输出：客户、订单数、行号、RANK、DENSE_RANK，按订单数降序取 15 行。
--
-- 口径说明：以客户表为主表 LEFT JOIN 销售订单，用 COUNT(so.so_id) 统计订单数，无订单客户显示 0；
--          题目未要求排除已取消订单，因此订单数按全部销售订单统计；
--          ROW_NUMBER / RANK / DENSE_RANK 都按订单数降序：ROW_NUMBER 并列时按客户名升序给唯一行号，
--          RANK 并列同名次且后续名次跳号，DENSE_RANK 并列同名次且后续名次不跳号；
--          最终按订单数降序、客户名升序取前 15 行。
-- 解析：ROW_NUMBER 结果绝对唯一（如 1,2,3,4）；RANK 遇并列会跳号（如 1,2,2,4）；
--      DENSE_RANK 遇并列不跳号（如 1,2,2,3）。
-- 复核结果：通过（15 行 × 5 列）。
-- ============================================================

USE erp;

WITH order_counts AS (
    SELECT c.cust_name AS 客户,
           COUNT(so.so_id) AS 订单数
    FROM customer AS c
    LEFT JOIN sales_order AS so ON so.cust_id = c.cust_id
    GROUP BY c.cust_id, c.cust_name
)
SELECT 客户,
       订单数,
       ROW_NUMBER() OVER (ORDER BY 订单数 DESC, 客户 ASC) AS '行号',
       RANK() OVER (ORDER BY 订单数 DESC)                AS `RANK`,
       DENSE_RANK() OVER (ORDER BY 订单数 DESC)          AS `DENSE_RANK`
FROM order_counts
ORDER BY 订单数 DESC, 客户 ASC
LIMIT 15;
