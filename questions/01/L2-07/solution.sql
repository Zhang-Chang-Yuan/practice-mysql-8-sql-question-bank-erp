-- ============================================================
-- L2-07 产线延期与达成分析
-- 业务域：MES    难度：L2    建议用时：35 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 只统计 已完工 与 已关闭 的工单。
--   2. 按产线输出：工单数、延期工单数（实际完工 > 计划完工）、平均延期天数、最长延期天数。
--   3. 延期天数用 DATEDIFF(finish_date, due_date)；未延期的工单不参与平均（AVG 自动忽略 NULL）。
--   4. 按平均延期天数降序。
--
-- 口径说明：只统计已完工、已关闭工单；延期定义 = 实际完工日期 > 计划完工日期（finish_date 为 NULL 时自然不判延期）；
--          平均延期天数只对延期工单求平均（CASE 不写 ELSE 返回 NULL，AVG 自动忽略），保留 2 位；
--          最长延期天数同样只从延期工单中取最大值；按平均延期天数降序，并列时按产线升序。
-- 复核结果：通过（5 行 × 5 列）。
-- ============================================================

USE erp;

SELECT wo.line_name                                                          AS '产线',
       COUNT(*)                                                              AS '工单数',
       SUM(CASE WHEN wo.finish_date > wo.due_date THEN 1 ELSE 0 END)         AS '延期工单数',
       ROUND(AVG(CASE
                     WHEN wo.finish_date > wo.due_date
                         THEN DATEDIFF(wo.finish_date, wo.due_date)
                 END), 2)                                                    AS '平均延期天数',
       MAX(CASE
               WHEN wo.finish_date > wo.due_date
                   THEN DATEDIFF(wo.finish_date, wo.due_date)
           END)                                                              AS '最长延期天数'
FROM work_order AS wo
WHERE wo.status IN ('已完工', '已关闭')
GROUP BY wo.line_name
ORDER BY AVG(CASE
                 WHEN wo.finish_date > wo.due_date
                     THEN DATEDIFF(wo.finish_date, wo.due_date)
             END) DESC,
         wo.line_name ASC;
