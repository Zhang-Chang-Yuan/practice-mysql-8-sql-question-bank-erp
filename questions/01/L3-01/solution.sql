-- ============================================================
-- L3-01 订单明细宽表（三表连接）
-- 业务域：ERP    难度：L3    建议用时：45 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 指定订单号 SO20250003。
--   2. 输出：订单号、下单日期、客户、物料编码、物料名称、数量、单价、折扣率、金额、税额。
--   3. 金额 = 数量 × 单价 × (1 − 折扣率)；税额 = 金额 × 税率。
--   4. 按物料编码排序。
--
-- 口径说明：以销售订单明细为驱动表，INNER JOIN 订单头、物料、客户；
--          金额 = 数量 × 单价 × (1 - 折扣率)，保留 2 位小数；
--          税额 = 金额（两位小数）× 税率，保留 2 位小数；
--          按物料编码升序。
-- 复核结果：通过（4 行 × 10 列）。
-- ============================================================

USE erp;

SELECT so.so_no                       AS '订单号',
       so.order_date                  AS '下单日期',
       c.cust_name                    AS '客户',
       m.mat_code                     AS '物料编码',
       m.mat_name                     AS '物料名称',
       soi.qty                        AS '数量',
       soi.unit_price                 AS '单价',
       soi.discount_rate              AS '折扣率',
       ROUND(soi.qty * soi.unit_price * (1 - soi.discount_rate), 2) AS '金额',
       ROUND(ROUND(soi.qty * soi.unit_price * (1 - soi.discount_rate), 2)
             * soi.tax_rate, 2)       AS '税额'
FROM sales_order_item AS soi
JOIN sales_order AS so ON so.so_id = soi.so_id
JOIN material AS m ON m.mat_id = soi.mat_id
JOIN customer AS c ON c.cust_id = so.cust_id
WHERE so.so_no = 'SO20250003'
ORDER BY m.mat_code ASC;
