-- ============================================================
-- L5-05 科目发生额与试算平衡表
-- 业务域：财务    难度：L5    建议用时：70 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按科目汇总全年借贷发生额。
--   2. 输出：科目编码、科目名称、类型、方向、借方发生额、贷方发生额、期末余额（按方向取正）。
--   3. 最后追加一行 合计，借方合计应等于贷方合计。
--   4. 用 WITH ROLLUP 生成合计行，并处理合计行的空标签。
--
-- 口径说明：只统计 2025 年已审核凭证的发生额；科目编码作为唯一分组键，使用 WITH ROLLUP 生成末尾合计行；
--          科目名称/类型/方向取同一科目下的值，合计行用空字符串处理空标签；
--          期末余额按科目方向取正：借方科目取 |借方 - 贷方|，贷方科目取 |贷方 - 借方|；合计行取借贷总差额绝对值；
--          数据中 V0057 为已审核但不平衡凭证（借贷差 1200），因此合计行借方与贷方相差 1200.00，属于审计提示。
-- 复核结果：修正 ROLLUP 多级小计问题后通过（9 个科目 + 1 行合计 = 10 行 × 7 列）。
-- ============================================================

USE erp;

SELECT COALESCE(a.account_code, '合计') AS '科目编码',
       CASE WHEN a.account_code IS NULL THEN '' ELSE MAX(a.account_name) END AS '科目名称',
       CASE WHEN a.account_code IS NULL THEN '' ELSE MAX(a.acc_type) END AS '类型',
       CASE WHEN a.account_code IS NULL THEN '' ELSE MAX(a.direction) END AS '方向',
       ROUND(SUM(e.debit), 2) AS '借方发生额',
       ROUND(SUM(e.credit), 2) AS '贷方发生额',
       ROUND(CASE
                 WHEN a.account_code IS NULL THEN ABS(SUM(e.debit) - SUM(e.credit))
                 WHEN MAX(a.direction) = '借' THEN ABS(SUM(e.debit) - SUM(e.credit))
                 ELSE ABS(SUM(e.credit) - SUM(e.debit))
             END, 2) AS '期末余额'
FROM chart_of_account AS a
JOIN gl_entry AS e ON e.account_code = a.account_code
JOIN gl_voucher AS v ON v.voucher_id = e.voucher_id
WHERE v.voucher_date >= '2025-01-01'
  AND v.voucher_date < '2026-01-01'
  AND v.status = '已审核'
GROUP BY a.account_code WITH ROLLUP;
