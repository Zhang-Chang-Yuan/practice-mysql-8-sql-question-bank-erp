-- ============================================================
-- L4-04 年度累计销售额与占比
-- 业务域：BI    难度：L4    建议用时：55 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按月汇总销售额。
--   2. 输出：月份、销售额、累计销售额（到当月为止）、全年占比（%）。
--   3. 累计用 SUM() OVER (ORDER BY 月份)；全年占比的分母用 SUM() OVER ()。
--
-- 口径说明：按月汇总销售额并排除已取消订单，月销售额保留 2 位；
--          累计销售额 = SUM(销售额) OVER (ORDER BY 月份)；
--          全年占比 = 当月销售额 / SUM(销售额) OVER () × 100，保留 2 位并用 NULLIF 防除零；
--          按月份升序输出。
-- 复核结果：通过（12 行 × 4 列）。
-- ============================================================

USE erp;

WITH monthly AS (
    SELECT DATE_FORMAT(so.order_date, '%Y-%m') AS 月份,
           ROUND(SUM(soi.qty * soi.unit_price * (1 - soi.discount_rate)), 2) AS 销售额
    FROM sales_order AS so
    JOIN sales_order_item AS soi ON soi.so_id = so.so_id
    WHERE so.status <> '已取消'
    GROUP BY DATE_FORMAT(so.order_date, '%Y-%m')
)
SELECT 月份,
       销售额,
       ROUND(SUM(销售额) OVER (ORDER BY 月份), 2) AS '累计销售额',
       ROUND(销售额 / NULLIF(SUM(销售额) OVER (), 0) * 100, 2) AS '全年占比'
FROM monthly
ORDER BY 月份 ASC;
