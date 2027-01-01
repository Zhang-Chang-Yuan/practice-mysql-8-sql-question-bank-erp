-- ============================================================
-- L2-03 订单状态月度透视
-- 业务域：ERP    难度：L2    建议用时：35 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按月份 × 状态做行转列（透视）：每个月一行，四种状态各一列。
--   2. 输出：月份、已完成、已发货、待发货、已取消、合计。
--   3. 只用一条 SQL，不要写 4 个子查询 UNION。
--
-- 口径说明：按订单月份分组，对四种状态分别做条件聚合计数；不预先过滤状态，合计为当月全部订单数；
--          单条 SELECT 完成透视，不需要 UNION 子查询。
-- 复核结果：通过（12 行 × 6 列）。
-- ============================================================

USE erp;

SELECT DATE_FORMAT(so.order_date, '%Y-%m')                   AS '月份',
       SUM(CASE WHEN so.status = '已完成' THEN 1 ELSE 0 END) AS '已完成',
       SUM(CASE WHEN so.status = '已发货' THEN 1 ELSE 0 END) AS '已发货',
       SUM(CASE WHEN so.status = '待发货' THEN 1 ELSE 0 END) AS '待发货',
       SUM(CASE WHEN so.status = '已取消' THEN 1 ELSE 0 END) AS '已取消',
       COUNT(*)                                              AS '合计'
FROM sales_order AS so
GROUP BY DATE_FORMAT(so.order_date, '%Y-%m')
ORDER BY DATE_FORMAT(so.order_date, '%Y-%m') ASC;
