-- ============================================================
-- L3-05 呆滞物料清单（NOT EXISTS）
-- 业务域：ERP    难度：L3    建议用时：45 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 基准日 2025-12-31，90 天窗口从 2025-10-02 起。
--   2. 条件：窗口内没有 OUT 类型的库存流水（用 NOT EXISTS）。
--   3. 输出：物料编码、物料名称、类别、当前结存。
--   4. 按当前结存降序。
--
-- 口径说明：基准日 2025-12-31，90 天窗口为 2025-10-02 ~ 2025-12-31（两端包含）；
--          NOT EXISTS 判断窗口内没有 OUT 类型的库存流水；
--          当前结存 = 该物料全部库存流水 SUM(qty)，无流水用 IFNULL 补 0；
--          按当前结存降序，并列按物料编码升序。
-- 复核结果：通过（14 行 × 4 列）。
-- ============================================================

USE erp;

SELECT m.mat_code         AS '物料编码',
       m.mat_name         AS '物料名称',
       m.category         AS '类别',
       IFNULL(s.stock, 0) AS '当前结存'
FROM material AS m
LEFT JOIN (
    SELECT mat_id, SUM(qty) AS stock
    FROM inventory_txn
    GROUP BY mat_id
) AS s ON s.mat_id = m.mat_id
WHERE NOT EXISTS (
    SELECT 1
    FROM inventory_txn AS it
    WHERE it.mat_id = m.mat_id
      AND it.txn_type = 'OUT'
      AND it.txn_date >= DATE_SUB('2025-12-31', INTERVAL 90 DAY)
      AND it.txn_date <= '2025-12-31'
)
ORDER BY IFNULL(s.stock, 0) DESC, m.mat_code ASC;
