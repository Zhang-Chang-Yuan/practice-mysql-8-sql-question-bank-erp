-- ============================================================
-- L2-04 库存结存金额（NULL 成本兜底）
-- 业务域：ERP    难度：L2    建议用时：35 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按物料汇总结存数量（入库正、出库负，直接 SUM）。
--   2. 成本优先取流水上的 unit_cost，为空则取物料 std_cost。
--   3. 输出：物料编码、物料名称、结存数量、结存金额、按标准成本金额、差异。
--   4. 只输出结存数量不为 0 的物料，按结存金额降序前 10。
--
-- 口径说明：库存流水 qty 入库为正、出库为负，结存数量直接 SUM(qty)；
--          成本优先取流水 unit_cost，为空则用物料 std_cost 兜底（COALESCE）；
--          差异 = 结存金额 - 按标准成本金额（保留符号，负数表示实际成本低于标准成本）；
--          只保留结存数量不为 0 的物料，按结存金额降序取前 10，金额保留 2 位。
-- 复核结果：修正 GROUP BY 与差异口径后通过（10 行 × 6 列）。
-- ============================================================

USE erp;

SELECT m.mat_code                                                     AS '物料编码',
       m.mat_name                                                     AS '物料名称',
       SUM(it.qty)                                                    AS '结存数量',
       ROUND(SUM(it.qty * COALESCE(it.unit_cost, m.std_cost)), 2)     AS '结存金额',
       ROUND(SUM(it.qty * m.std_cost), 2)                             AS '按标准成本金额',
       ROUND(SUM(it.qty * COALESCE(it.unit_cost, m.std_cost))
             - SUM(it.qty * m.std_cost), 2)                           AS '差异'
FROM inventory_txn AS it
JOIN material AS m ON m.mat_id = it.mat_id
GROUP BY m.mat_id, m.mat_code, m.mat_name
HAVING SUM(it.qty) <> 0
ORDER BY SUM(it.qty * COALESCE(it.unit_cost, m.std_cost)) DESC, m.mat_code ASC
LIMIT 10;
