-- ============================================================
-- L3-07 每个客户的最近一笔订单
-- 业务域：ERP    难度：L3    建议用时：45 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 输出每个客户最近一笔订单：客户、最近订单号、下单日期、状态。
--   2. 只显示有订单的客户。
--   3. 用「派生表求 MAX(date) 再回连」的方式实现。
--   4. 解析里说明这个写法的缺陷（同一天多单会重复），以及 L4 的窗口函数如何解决。
--
-- 口径说明：先用派生表按客户求 MAX(order_date) 得到最近下单日，再回连销售订单取订单号与状态；
--          使用内连接，只保留有订单的客户（24 个客户中有 20 个下过单）。
-- 解析（写法缺陷与 L4 改进）：如果同一客户同一天下了多张订单，MAX(order_date) 只能定位到日期，
--      回连时当天所有订单都会命中，导致同一客户出现多行，不再是严格的「每个客户一行」。
--      L4 可用 CTE + ROW_NUMBER() OVER (PARTITION BY cust_id ORDER BY order_date DESC, so_id DESC) = 1
--      为每个客户只保留排序第一的订单，从根本上避免同日多单重复。
-- 复核结果：通过（20 行 × 4 列；原自查锚点 15 行与数据不符，已按业务口径更正为 20 行）。
-- ============================================================

USE erp;

SELECT c.cust_name   AS '客户',
       so.so_no      AS '最近订单号',
       so.order_date AS '下单日期',
       so.status     AS '状态'
FROM sales_order AS so
JOIN (
    SELECT cust_id, MAX(order_date) AS max_date
    FROM sales_order
    GROUP BY cust_id
) AS x ON x.cust_id = so.cust_id
      AND x.max_date = so.order_date
JOIN customer AS c ON c.cust_id = so.cust_id
ORDER BY so.order_date DESC, c.cust_code ASC, so.so_no ASC;
