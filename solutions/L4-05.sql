-- ============================================================
-- L4-05 三个月移动平均
-- 业务域：BI    难度：L4    建议用时：55 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按月汇总销售额。
--   2. 输出：月份、销售额、三月移动平均（当月 + 前两个月，取平均）。
--   3. 用 ROWS BETWEEN 2 PRECEDING AND CURRENT ROW 明确窗口范围。
--   4. 前两个月样本不足时，按实际存在的月份求平均（不要当成 0）。
--
-- 口径说明：按月汇总销售额并排除已取消订单，月销售额保留 2 位；
--          三月移动平均 = AVG(销售额) OVER (ORDER BY 月份 ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)，保留 2 位；
--          窗口从分区首行开始，前两个月不存在时 AVG 自动只对实际存在的月份求平均，不会按 0 补足。
-- 复核结果：通过（12 行 × 3 列）。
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
       ROUND(AVG(销售额) OVER (
           ORDER BY 月份
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ), 2) AS '三月移动平均'
FROM monthly
ORDER BY 月份 ASC;
