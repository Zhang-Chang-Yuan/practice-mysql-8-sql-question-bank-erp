-- ============================================================
-- L3-03 采购过原材料的供应商（IN 子查询）
-- 业务域：ERP    难度：L3    建议用时：45 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 条件：该供应商有 已收货 的采购单，且订单里至少有一行是 原材料 类别。
--   2. 输出：供应商编码、供应商、评级。
--   3. 用 IN 子查询实现；解析里说明它与 EXISTS、JOIN + DISTINCT 的区别。
--
-- 口径说明：用 IN 子查询取「存在已收货采购单，且该采购单至少有一行原材料」的供应商 ID 集合；
--          IN 具有集合去重语义，同一供应商有多张符合条件的采购单也不会重复输出；
--          按供应商编码升序保证结果稳定。
-- 解析（IN / EXISTS / JOIN + DISTINCT 的区别）：
--   1) IN：子查询只返回单列集合，写法直观并自动去重；若子查询结果含 NULL，NOT IN 需特别处理。
--   2) EXISTS：只判断相关子查询是否存在命中行，命中即可短路，通常更适合大数据量或相关条件；
--      不要求返回具体列，语义上更贴近「存在性判断」。
--   3) JOIN + DISTINCT：直接连接后显式去重，可同时取子查询表的其他列；
--      但连接会先放大行数再去重，存在额外开销，且容易漏写 DISTINCT 导致重复。
-- 复核结果：通过（11 行 × 3 列）。
-- ============================================================

USE erp;

SELECT s.sup_code AS '供应商编码',
       s.sup_name AS '供应商',
       s.rating   AS '评级'
FROM supplier AS s
WHERE s.sup_id IN (
    SELECT po.sup_id
    FROM purchase_order AS po
    JOIN purchase_order_item AS poi ON poi.po_id = po.po_id
    JOIN material AS m ON m.mat_id = poi.mat_id
    WHERE po.status = '已收货'
      AND m.category = '原材料'
)
ORDER BY s.sup_code ASC;
