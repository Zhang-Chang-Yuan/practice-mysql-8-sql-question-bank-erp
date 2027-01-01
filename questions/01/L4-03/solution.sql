-- ============================================================
-- L4-03 月度销售额环比
-- 业务域：BI    难度：L4    建议用时：55 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按月汇总销售额（排除已取消订单）。
--   2. 用 LAG 取上月销售额，算环比增长率 = (本月 − 上月) / 上月 × 100。
--   3. 输出：月份、销售额、上月销售额、环比增长率（2 位小数）。
--   4. 1 月没有上月，环比显示为空（NULL）。
--
-- 口径说明：按月汇总销售额并排除已取消订单，月销售额保留 2 位；
--          用 LAG(销售额, 1) 按月份顺序取上月销售额；
--          环比增长率 = (本月销售额 - 上月销售额) / 上月销售额 × 100，保留 2 位，分母用 NULLIF 防除零；
--          1 月没有上月，上月销售额与环比增长率均为 NULL。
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
),
monthly_lag AS (
    SELECT 月份,
           销售额,
           LAG(销售额, 1) OVER (ORDER BY 月份) AS 上月销售额
    FROM monthly
)
SELECT 月份,
       销售额,
       上月销售额,
       ROUND((销售额 - 上月销售额) / NULLIF(上月销售额, 0) * 100, 2) AS '环比增长率'
FROM monthly_lag
ORDER BY 月份 ASC;
