-- ============================================================
-- L2-10 凭证借贷平衡校验
-- 业务域：财务    难度：L2    建议用时：35 分钟
-- ------------------------------------------------------------
-- 需求：
--   1. 按会计期间汇总：凭证数、借方合计、贷方合计、差额。
--   2. 额外输出一列 校验结果：差额绝对值 < 0.005 为 平衡，否则 不平。
--   3. 把 不平 的期间排在最前面。
--
-- 口径说明：按会计期间汇总，凭证数按凭证头 ID 去重（同一凭证可能有多条分录）；
--          差额 = 借方合计 - 贷方合计，使用 ABS(差额) < 0.005 容忍分位误差并输出校验结果；
--          不平稳的期间排在最前，其次按会计期间升序。
-- 复核结果：通过（12 行 × 6 列，含 2025-12 差额 1200.00 的不平期间）。
-- ============================================================

USE erp;

SELECT gv.period                                                              AS '会计期间',
       COUNT(DISTINCT gv.voucher_id)                                           AS '凭证数',
       SUM(ge.debit)                                                           AS '借方合计',
       SUM(ge.credit)                                                          AS '贷方合计',
       SUM(ge.debit) - SUM(ge.credit)                                          AS '差额',
       CASE
           WHEN ABS(SUM(ge.debit) - SUM(ge.credit)) < 0.005 THEN '平衡'
           ELSE '不平'
       END                                                                     AS '校验结果'
FROM gl_voucher AS gv
JOIN gl_entry AS ge ON ge.voucher_id = gv.voucher_id
GROUP BY gv.period
ORDER BY CASE WHEN ABS(SUM(ge.debit) - SUM(ge.credit)) < 0.005 THEN 1 ELSE 0 END,
         gv.period ASC;
