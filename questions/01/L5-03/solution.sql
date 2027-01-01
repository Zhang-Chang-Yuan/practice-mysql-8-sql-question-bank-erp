-- ============================================================
-- L5-03 工单达成率与良品率看板
-- 业务域：MES    难度：L5    建议用时：70 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 取 已完工、已关闭、进行中 的工单。
--   2. 输出：工单号、产出物料、产线、计划数、完工数、达成率、良品数、报废数、良品率、总工时、每小时产出、延期天数。
--   3. 良品率 = 良品 / (良品 + 报废) × 100；没有报工记录时良品率显示为空。
--   4. 延期天数：未完工为空，未延期为 0，延期为实际天数。
--   5. 按良品率升序（最差在前）取 12 行。
--
-- 口径说明：只统计 已完工、已关闭、进行中 的工单；报工数据按工单先聚合再左连接，避免行数放大；
--          达成率 = 完工数 / 计划数 × 100，计划数用 NULLIF 防除零；
--          良品率 = 良品数 / (良品数 + 报废数) × 100，无报工记录时为 NULL；
--          每小时产出 = 完工数 / 总工时；延期天数：未完工（finish_date 为空）为 NULL，未延期为 0，延期为实际天数；
--          按良品率升序（NULL 在前，最差在前）、工单号升序取前 12 行。
-- 复核结果：通过（12 行 × 12 列）。
-- ============================================================

USE erp;

WITH rpt AS (
    SELECT wo_id,
           SUM(good_qty) AS good_qty,
           SUM(scrap_qty) AS scrap_qty,
           SUM(work_hours) AS work_hours
    FROM production_report
    GROUP BY wo_id
)
SELECT wo.wo_no AS '工单号',
       m.mat_name AS '产出物料',
       wo.line_name AS '产线',
       wo.plan_qty AS '计划数',
       wo.actual_qty AS '完工数',
       ROUND(wo.actual_qty / NULLIF(wo.plan_qty, 0) * 100, 2) AS '达成率',
       IFNULL(r.good_qty, 0) AS '良品数',
       IFNULL(r.scrap_qty, 0) AS '报废数',
       ROUND(r.good_qty / NULLIF(r.good_qty + r.scrap_qty, 0) * 100, 2) AS '良品率',
       ROUND(IFNULL(r.work_hours, 0), 2) AS '总工时',
       ROUND(wo.actual_qty / NULLIF(r.work_hours, 0), 2) AS '每小时产出',
       CASE
           WHEN wo.finish_date IS NULL THEN NULL
           WHEN wo.finish_date <= wo.due_date THEN 0
           ELSE DATEDIFF(wo.finish_date, wo.due_date)
       END AS '延期天数'
FROM work_order AS wo
JOIN material AS m ON m.mat_id = wo.mat_id
LEFT JOIN rpt AS r ON r.wo_id = wo.wo_id
WHERE wo.status IN ('已完工', '已关闭', '进行中')
ORDER BY 良品率 ASC, wo.wo_no ASC
LIMIT 12;
