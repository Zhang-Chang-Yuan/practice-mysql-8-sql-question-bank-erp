-- ============================================================
-- L3-06 安全库存补货建议（标量子查询）
-- 业务域：ERP    难度：L3    建议用时：45 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 计算当前库存 = 该物料所有流水数量之和（没有流水算 0）。
--   2. 输出：物料编码、物料名称、类别、安全库存、当前库存、差异、建议。
--   3. 建议：低于安全库存时输出 需补货 xxx（xxx = 安全库存 − 当前库存），否则输出 充足。
--   4. 按差异升序（最缺的在前）取 15 行。
--
-- 口径说明：当前库存 = 该物料全部库存流水 SUM(qty)，无流水用 IFNULL 返回 0；
--          差异 = 当前库存 - 安全库存，负数表示缺口，因此按差异升序即最缺的在前；
--          建议：当前库存 < 安全库存时输出「需补货 缺口数」（缺口 = 安全库存 - 当前库存），否则输出「充足」；
--          按差异升序、物料编码升序取前 15 行。
-- 解析：标量子查询在 SELECT 中重复计算了库存；L4 可先用 CTE 按物料聚合一次库存再关联物料，避免重复扫描。
-- 复核结果：通过（15 行 × 7 列）。
-- ============================================================

USE erp;

SELECT m.mat_code       AS '物料编码',
       m.mat_name       AS '物料名称',
       m.category       AS '类别',
       m.safety_stock   AS '安全库存',
       (SELECT IFNULL(SUM(qty), 0)
        FROM inventory_txn AS it
        WHERE it.mat_id = m.mat_id) AS '当前库存',
       (SELECT IFNULL(SUM(qty), 0)
        FROM inventory_txn AS it
        WHERE it.mat_id = m.mat_id) - m.safety_stock AS '差异',
       CASE
           WHEN m.safety_stock > (SELECT IFNULL(SUM(qty), 0)
                                  FROM inventory_txn AS it
                                  WHERE it.mat_id = m.mat_id)
               THEN CONCAT('需补货 ', m.safety_stock - (SELECT IFNULL(SUM(qty), 0)
                                                       FROM inventory_txn AS it
                                                       WHERE it.mat_id = m.mat_id))
           ELSE '充足'
       END AS '建议'
FROM material AS m
ORDER BY 差异 ASC, m.mat_code ASC
LIMIT 15;
