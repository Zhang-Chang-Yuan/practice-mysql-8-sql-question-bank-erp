-- ============================================================
-- L2-02 月度销售汇总
-- 业务域：BI    难度：L2    建议用时：35 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按订单月份分组，排除 已取消 订单。
--   2. 输出：月份（yyyy-MM）、订单数、客户数、销售数量、销售额。
--   3. 销售额 = Σ 数量 × 单价 × (1 − 折扣率)，金额保留 2 位。
--   4. 按月份升序，12 行。
--
-- 口径说明：按订单月份汇总，统一排除已取消订单；销售额 = Σ(数量 × 单价 × (1-折扣率))，金额保留 2 位；
--          订单数按订单 ID 去重，客户数按客户 ID 去重；按月份升序输出（自然得到 12 行，无需硬编码 LIMIT）。
-- 复核结果：通过（12 行 × 5 列）。
-- ============================================================

USE erp;

SELECT DATE_FORMAT(so.order_date, '%Y-%m')                                  AS '月份',
       COUNT(DISTINCT so.so_id)                                                AS '订单数',
       COUNT(DISTINCT so.cust_id)                                              AS '客户数',
       SUM(soi.qty)                                                            AS '销售数量',
       ROUND(SUM(soi.qty * soi.unit_price * (1 - soi.discount_rate)), 2)       AS '销售额'
FROM sales_order AS so
JOIN sales_order_item AS soi ON soi.so_id = so.so_id
WHERE so.status <> '已取消'
GROUP BY DATE_FORMAT(so.order_date, '%Y-%m')
ORDER BY DATE_FORMAT(so.order_date, '%Y-%m') ASC;
