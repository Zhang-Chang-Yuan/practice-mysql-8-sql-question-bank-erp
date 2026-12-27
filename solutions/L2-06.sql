-- ============================================================
-- L2-06 大额供应商筛选（HAVING）
-- 业务域：ERP    难度：L2    建议用时：35 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 排除 已取消 采购单。
--   2. 按供应商汇总：采购单数、采购数量、含税金额、单行均价。
--   3. 只保留含税金额 > 100000 的供应商，按金额降序。
--
-- 口径说明：排除已取消采购单；采购含税金额 = 数量 × 含税单价（单价已含税，不再乘税率）；
--          单行均价 = 明细行含税金额的平均值（AVG(qty × unit_price)），不是平均单价；
--          仅保留含税金额 > 100000 的供应商，按金额降序，金额相同时按供应商编码升序。
-- 复核结果：补齐 GROUP BY 非聚合列并统一取整后通过（4 行 × 6 列）。
-- ============================================================

USE erp;

SELECT s.sup_code                                  AS '供应商编码',
       s.sup_name                                  AS '供应商名称',
       COUNT(DISTINCT po.po_id)                    AS '采购单数',
       SUM(poi.qty)                                AS '采购数量',
       ROUND(SUM(poi.qty * poi.unit_price), 2)     AS '含税金额',
       ROUND(AVG(poi.qty * poi.unit_price), 2)     AS '单行均价'
FROM purchase_order AS po
JOIN supplier AS s ON s.sup_id = po.sup_id
JOIN purchase_order_item AS poi ON poi.po_id = po.po_id
WHERE po.status <> '已取消'
GROUP BY s.sup_id, s.sup_code, s.sup_name
HAVING SUM(poi.qty * poi.unit_price) > 100000
ORDER BY SUM(poi.qty * poi.unit_price) DESC, s.sup_code ASC;
