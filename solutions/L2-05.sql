-- ============================================================
-- L2-05 客户订单号合并显示
-- 业务域：ERP    难度：L2    建议用时：35 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按客户聚合，只保留订单数 ≥ 3 的客户。
--   2. 输出：客户、订单数、订单号清单（按日期排序，用逗号加空格分隔）、首单日期、末单日期。
--   3. 按订单数降序取前 8。
--
-- 口径说明：按客户汇总全部销售订单（题目未要求排除状态），只保留订单数 ≥ 3 的客户；
--          订单号按日期升序并用「逗号 + 空格」分隔；按订单数降序取前 8，并列时按客户名称升序。
-- 复核结果：补齐 GROUP BY 非聚合列后通过（6 行 × 5 列）。
-- ============================================================

USE erp;

SELECT c.cust_name                                                        AS '客户',
       COUNT(*)                                                           AS '订单数',
       GROUP_CONCAT(so.so_no ORDER BY so.order_date ASC, so.so_no ASC SEPARATOR ', ') AS '订单号清单',
       MIN(so.order_date)                                                 AS '首单日期',
       MAX(so.order_date)                                                 AS '末单日期'
FROM sales_order AS so
JOIN customer AS c ON c.cust_id = so.cust_id
GROUP BY so.cust_id, c.cust_name
HAVING COUNT(*) >= 3
ORDER BY COUNT(*) DESC, c.cust_name ASC
LIMIT 8;
