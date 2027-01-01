-- ============================================================
-- L4-08 类别内销售额占比与排名
-- 业务域：BI    难度：L4    建议用时：55 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按物料类别 + 物料汇总销售额（排除已取消订单）。
--   2. 输出：类别、物料、销售额、类别内占比、类别内排名。
--   3. 占比分母用 SUM() OVER (PARTITION BY 类别)。
--   4. 按类别、类别内排名排序。
--
-- 口径说明：统计 2025 年未取消订单中有销售发生的物料（题目未要求补 0，按有销售明细的物料汇总，共 10 个）；
--          先按物料汇总销售额并保留 2 位，再关联物料主数据取得类别与物料名称；
--          类别内占比 = 物料销售额 / SUM(销售额) OVER (PARTITION BY 类别) × 100，分母用 NULLIF 防除零；
--          类别内排名用 RANK() 按销售额降序计算；按类别、类别内排名、物料名升序输出。
-- 复核结果：通过（10 行 × 5 列）。
-- ============================================================

USE erp;

WITH material_sales AS (
    SELECT m.category,
           m.mat_code,
           m.mat_name,
           ROUND(SUM(soi.qty * soi.unit_price * (1 - soi.discount_rate)), 2) AS 销售额
    FROM sales_order AS so
    JOIN sales_order_item AS soi ON soi.so_id = so.so_id
    JOIN material AS m ON m.mat_id = soi.mat_id
    WHERE so.status <> '已取消'
    GROUP BY m.mat_id, m.mat_code, m.category, m.mat_name
)
SELECT category AS '类别',
       mat_name AS '物料',
       销售额   AS '销售额',
       ROUND(销售额 / NULLIF(SUM(销售额) OVER (PARTITION BY category), 0) * 100, 2) AS '类别内占比',
       RANK() OVER (PARTITION BY category ORDER BY 销售额 DESC) AS '类别内排名'
FROM material_sales
ORDER BY category ASC, 类别内排名 ASC, mat_name ASC;
