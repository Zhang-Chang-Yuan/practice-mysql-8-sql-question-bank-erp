-- ============================================================
-- L1-06 去重与分页
-- 业务域：ERP    难度：L1    建议用时：25 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 从销售订单里取出出现过的客户（去重），并关联客户名称。
--   2. 按客户 ID 升序，跳过前 5 条，取 10 条（第 2 页，每页 10 条）。
--   3. 输出：客户ID、客户名称。
--   4. 在解析里对比 DISTINCT 与 GROUP BY 的差别。
--
-- 口径说明：从销售订单中取出现过的客户并关联客户名称；按客户 ID 升序，LIMIT 5, 10 表示跳过前 5 条取 10 条，即第 2 页。
-- 解析：DISTINCT 对 SELECT 的整行结果去重，适合无聚合的明细去重；
--      GROUP BY 按列分组，通常配合 COUNT/SUM 等聚合函数，并受 ONLY_FULL_GROUP_BY 约束。
--      本查询没有聚合计算，DISTINCT 语义更直接；写成 GROUP BY so.cust_id, c.cust_name 结果相同，
--      但需要聚合统计时仍需 GROUP BY，不能只靠 DISTINCT。
-- 复核结果：通过（10 行 × 2 列）。
-- ============================================================

USE erp;

SELECT DISTINCT so.cust_id AS '客户ID',
       c.cust_name          AS '客户名称'
FROM sales_order AS so
JOIN customer AS c ON c.cust_id = so.cust_id
ORDER BY so.cust_id ASC
LIMIT 5, 10;
