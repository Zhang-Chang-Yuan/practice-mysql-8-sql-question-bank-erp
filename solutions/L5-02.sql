-- ============================================================
-- L5-02 物料 ABC 分类（累计占比）
-- 业务域：ERP    难度：L5    建议用时：70 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按物料汇总 2025 年销售额。
--   2. 按销售额降序计算累计占比：≤70% 为 A，≤90% 为 B，其余为 C。
--   3. 输出：物料编码、物料名称、销售额、累计占比、ABC分类。
--
-- 口径说明：按物料汇总 2025 年未取消订单销售额，金额保留 2 位；仅统计有销售发生的物料；
--          按销售额降序（并列按物料编码升序）计算累计占比：
--          累计占比 = 累计销售额 / 全部物料销售额合计 × 100，保留 2 位；
--          ABC 分档：累计占比 ≤ 70% 为 A，≤ 90% 为 B，其余为 C。
-- 复核结果：通过（10 行 × 5 列）。
-- ============================================================

USE erp;

WITH mat_sales AS (
    SELECT m.mat_code,
           m.mat_name,
           ROUND(SUM(soi.qty * soi.unit_price * (1 - soi.discount_rate)), 2) AS sales_amount
    FROM material AS m
    JOIN sales_order_item AS soi ON soi.mat_id = m.mat_id
    JOIN sales_order AS so ON so.so_id = soi.so_id
    WHERE so.status <> '已取消'
      AND so.order_date >= '2025-01-01'
      AND so.order_date < '2026-01-01'
    GROUP BY m.mat_id, m.mat_code, m.mat_name
),
mat_pct AS (
    SELECT mat_code,
           mat_name,
           sales_amount,
           ROUND(
               SUM(sales_amount) OVER (ORDER BY sales_amount DESC, mat_code ASC)
               / NULLIF(SUM(sales_amount) OVER (), 0) * 100,
               2
           ) AS cumulative_pct
    FROM mat_sales
)
SELECT mat_code       AS '物料编码',
       mat_name       AS '物料名称',
       sales_amount   AS '销售额',
       cumulative_pct AS '累计占比',
       CASE
           WHEN cumulative_pct <= 70 THEN 'A'
           WHEN cumulative_pct <= 90 THEN 'B'
           ELSE 'C'
       END            AS 'ABC分类'
FROM mat_pct
ORDER BY sales_amount DESC, mat_code ASC;
