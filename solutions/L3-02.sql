-- ============================================================
-- L3-02 客户销售汇总（LEFT JOIN 补零）
-- 业务域：ERP    难度：L3    建议用时：45 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 以客户表为主表，左连接订单和明细。
--   2. 输出：客户编码、客户、区域、订单数、销售额。
--   3. 没有订单的客户，订单数显示 0、销售额显示 0（不能是 NULL）。
--   4. 排除已取消订单，按销售额降序（全表 24 行）。
--
-- 口径说明：以客户表为主表，LEFT JOIN 销售订单和销售明细；
--          排除已取消订单的条件放在 LEFT JOIN ... ON 中，避免无订单客户被 WHERE 误过滤；
--          订单数 = COUNT(DISTINCT so.so_id)，无订单客户的销售额用 IFNULL 补 0；
--          按销售额降序，并列按客户编码升序。
-- 复核结果：通过（24 行 × 5 列，含 4 个零单客户且销售额为 0.00）。
-- ============================================================

USE erp;

SELECT c.cust_code                    AS '客户编码',
       c.cust_name                    AS '客户',
       c.region                       AS '区域',
       COUNT(DISTINCT so.so_id)       AS '订单数',
       IFNULL(ROUND(SUM(soi.qty * soi.unit_price * (1 - soi.discount_rate)), 2), 0) AS '销售额'
FROM customer AS c
LEFT JOIN sales_order AS so
       ON so.cust_id = c.cust_id
      AND so.status <> '已取消'
LEFT JOIN sales_order_item AS soi ON soi.so_id = so.so_id
GROUP BY c.cust_id, c.cust_code, c.cust_name, c.region
ORDER BY 销售额 DESC, c.cust_code ASC;
