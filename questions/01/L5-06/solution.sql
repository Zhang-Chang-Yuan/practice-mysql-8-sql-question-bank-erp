-- ============================================================
-- L5-06 库存周转天数
-- 业务域：ERP    难度：L5    建议用时：70 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 年出库金额 = Σ |出库数量| × (流水成本 或 标准成本)。
--   2. 期末库存金额 ≈ 期末结存数量 × 标准成本。
--   3. 周转次数 = 年出库金额 / 期末库存金额；周转天数 = 365 / 周转次数。
--   4. 输出：物料编码、物料名称、期末结存、年出库金额、周转次数、周转天数，只取结存 > 0 的，按天数降序前 12。
--
-- 口径说明：期末结存 = 截至 2025-12-31 全部库存流水 SUM(qty)；
--          年出库金额 = 2025 年 OUT 流水 Σ |qty| × COALESCE(unit_cost, std_cost)，金额保留 2 位；
--          期末库存金额 = 期末结存 × 物料标准成本；
--          周转次数 = 年出库金额 / 期末库存金额，周转天数 = 365 / 周转次数，均用 NULLIF 防除零；
--          仅取期末结存 > 0 的物料，无出库物料年出库金额为 0.00、周转指标为空；按周转天数降序取前 12。
-- 复核结果：通过（12 行 × 6 列）。
-- ============================================================

USE erp;

WITH ending_stock AS (
    SELECT mat_id,
           SUM(qty) AS ending_qty
    FROM inventory_txn
    WHERE txn_date <= '2025-12-31'
    GROUP BY mat_id
),
outbound AS (
    SELECT it.mat_id,
           SUM(ABS(it.qty) * COALESCE(it.unit_cost, m.std_cost)) AS outbound_amount
    FROM inventory_txn AS it
    JOIN material AS m ON m.mat_id = it.mat_id
    WHERE it.txn_type = 'OUT'
      AND it.txn_date >= '2025-01-01'
      AND it.txn_date < '2026-01-01'
    GROUP BY it.mat_id
),
turnover AS (
    SELECT m.mat_code,
           m.mat_name,
           es.ending_qty,
           ROUND(COALESCE(ob.outbound_amount, 0), 2) AS outbound_amount,
           es.ending_qty * m.std_cost AS ending_amount
    FROM ending_stock AS es
    JOIN material AS m ON m.mat_id = es.mat_id
    LEFT JOIN outbound AS ob ON ob.mat_id = es.mat_id
    WHERE es.ending_qty > 0
)
SELECT mat_code AS '物料编码',
       mat_name AS '物料名称',
       ending_qty AS '期末结存',
       outbound_amount AS '年出库金额',
       ROUND(outbound_amount / NULLIF(ending_amount, 0), 2) AS '周转次数',
       ROUND(365 / NULLIF(outbound_amount / NULLIF(ending_amount, 0), 0), 2) AS '周转天数'
FROM turnover
ORDER BY 周转天数 DESC, mat_code ASC
LIMIT 12;
