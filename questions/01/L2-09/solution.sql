-- ============================================================
-- L2-09 日期维度：月份 / 季度 / 月末
-- 业务域：BI    难度：L2    建议用时：35 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按订单月份分组。
--   2. 输出：月份、季度（如 2025-Q1）、当月天数、月末日期、订单数。
--   3. 季度用 QUARTER() 拼字符串；月末用 LAST_DAY()。
--
-- 口径说明：按订单月份分组统计订单数（题目未要求排除订单状态）；用 MIN(order_date) 代表当月日期，
--          使 YEAR / QUARTER / LAST_DAY 等非聚合表达式在 ONLY_FULL_GROUP_BY 下合法；
--          季度格式为 yyyy-Qn，当月天数取月末日期的 DAY，月末日期用 LAST_DAY。
-- 复核结果：通过（12 行 × 5 列）。
-- ============================================================

USE erp;

SELECT DATE_FORMAT(MIN(so.order_date), '%Y-%m')                              AS '月份',
       CONCAT(YEAR(MIN(so.order_date)), '-Q', QUARTER(MIN(so.order_date)))    AS '季度',
       DAY(LAST_DAY(MIN(so.order_date)))                                      AS '当月天数',
       LAST_DAY(MIN(so.order_date))                                           AS '月末日期',
       COUNT(*)                                                               AS '订单数'
FROM sales_order AS so
GROUP BY DATE_FORMAT(so.order_date, '%Y-%m')
ORDER BY MIN(so.order_date) ASC;
