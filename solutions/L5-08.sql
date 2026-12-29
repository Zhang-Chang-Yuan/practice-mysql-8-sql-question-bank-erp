-- ============================================================
-- L5-08 产线日报：产量、良品率与抽检不良率
-- 业务域：MES    难度：L5    建议用时：70 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按产线 + 日期汇总报工：良品数、报废数、工时、良品率、每小时产出。
--   2. 同一天再关联质检：抽检数、不良数、抽检不良率。
--   3. 输出：产线、日期、良品、报废、良品率、每小时产出、抽检数、不良数、抽检不良率。
--   4. 没有质检记录的日子，抽检相关列显示 0 而不是 NULL。
--   5. 按抽检不良率降序、日期升序取 15 行。
--
-- 口径说明：报工与质检分别先聚合到「产线 + 日期」粒度，再 LEFT JOIN，避免明细行数相乘；
--          良品率 = 良品 / (良品 + 报废) × 100；每小时产出 = 良品 / 工时，均保留 2 位并用 NULLIF 防除零；
--          无质检记录的日期：抽检数、不良数显示 0，抽检不良率显示 0.00；
--          按抽检不良率降序、日期升序、产线升序取前 15 行。
-- 复核结果：通过（15 行 × 9 列）。
-- ============================================================

USE erp;

WITH report_daily AS (
    SELECT wo.line_name,
           pr.report_date,
           SUM(pr.good_qty) AS good_qty,
           SUM(pr.scrap_qty) AS scrap_qty,
           SUM(pr.work_hours) AS work_hours
    FROM production_report AS pr
    JOIN work_order AS wo ON wo.wo_id = pr.wo_id
    GROUP BY wo.line_name, pr.report_date
),
inspect_daily AS (
    SELECT wo.line_name,
           qi.inspect_date,
           SUM(qi.sample_qty) AS sample_qty,
           SUM(qi.defect_qty) AS defect_qty
    FROM quality_inspect AS qi
    JOIN work_order AS wo ON wo.wo_id = qi.wo_id
    GROUP BY wo.line_name, qi.inspect_date
)
SELECT r.line_name AS '产线',
       r.report_date AS '日期',
       r.good_qty AS '良品',
       r.scrap_qty AS '报废',
       ROUND(r.good_qty / NULLIF(r.good_qty + r.scrap_qty, 0) * 100, 2) AS '良品率',
       ROUND(r.good_qty / NULLIF(r.work_hours, 0), 2) AS '每小时产出',
       IFNULL(q.sample_qty, 0) AS '抽检数',
       IFNULL(q.defect_qty, 0) AS '不良数',
       CASE
           WHEN q.sample_qty IS NULL OR q.sample_qty = 0 THEN 0.00
           ELSE ROUND(q.defect_qty / NULLIF(q.sample_qty, 0) * 100, 2)
       END AS '抽检不良率'
FROM report_daily AS r
LEFT JOIN inspect_daily AS q
       ON q.line_name = r.line_name
      AND q.inspect_date = r.report_date
ORDER BY 抽检不良率 DESC, r.report_date ASC, r.line_name ASC
LIMIT 15;
