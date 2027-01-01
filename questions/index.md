# 出题范围与题目索引

当前 **40 道题**全部属于第 `01` 期，统一放在 `questions/01/<题号>/` 下，每题一个目录：

- `README.md`：具体题面、需求、提示、验收清单与自查锚点
- `solution.sql`：答题文件（批量执行用 `tools/run-mine.sh`）

> `questions/` 是期目录的父级，期目录使用两位数字 `01`–`99`。后续新增期时在 `questions/` 下创建 `02/`、`03/` 等目录即可。

## 出题范围

- [L1-基础查询](L1-basic-queries.md)
- [L2-函数与聚合](L2-functions-and-aggregation.md)
- [L3-多表连接与子查询](L3-joins-and-subqueries.md)
- [L4-窗口函数与CTE](L4-window-functions-and-cte.md)
- [L5-综合报表](L5-comprehensive-reports.md)

## 40 题总表

| 题号 | 难度 | 域 | 题目 | 主要函数/语法 | 题面 |
| --- | --- | --- | --- | --- | --- |
| L1-01 | L1 | ERP | 客户档案筛选 | WHERE 多条件、ROUND | [题目](01/L1-01/README.md) |
| L1-02 | L1 | ERP | 物料模糊查询与条件优先级 | LIKE、AND/OR 优先级 | [题目](01/L1-02/README.md) |
| L1-03 | L1 | MES | 未完工工单看板 | IN、JOIN | [题目](01/L1-03/README.md) |
| L1-04 | L1 | 财务 | 应收账款初筛 | JOIN、计算列 | [题目](01/L1-04/README.md) |
| L1-05 | L1 | BI | 员工花名册与工龄 | JOIN 部门、DATE_FORMAT | [题目](01/L1-05/README.md) |
| L1-06 | L1 | ERP | 去重与分页 | DISTINCT、LIMIT offset,count | [题目](01/L1-06/README.md) |
| L2-01 | L2 | ERP | 手机号与姓名脱敏 | CONCAT、LEFT | [题目](01/L2-01/README.md) |
| L2-02 | L2 | BI | 月度销售汇总 | DATE_FORMAT 分组、COUNT DISTINCT | [题目](01/L2-02/README.md) |
| L2-03 | L2 | ERP | 订单状态月度透视 | SUM(CASE WHEN) 条件聚合、行列转换 | [题目](01/L2-03/README.md) |
| L2-04 | L2 | ERP | 库存结存金额（NULL 成本兜底） | COALESCE / IFNULL、SUM | [题目](01/L2-04/README.md) |
| L2-05 | L2 | ERP | 客户订单号合并显示 | GROUP_CONCAT、ORDER BY ... SEPARATOR | [题目](01/L2-05/README.md) |
| L2-06 | L2 | ERP | 大额供应商筛选（HAVING） | 多表 JOIN、SUM/AVG | [题目](01/L2-06/README.md) |
| L2-07 | L2 | MES | 产线延期与达成分析 | DATEDIFF、条件聚合 | [题目](01/L2-07/README.md) |
| L2-08 | L2 | ERP | 装箱数与金额取整 | CEIL、ROUND(x,2) | [题目](01/L2-08/README.md) |
| L2-09 | L2 | BI | 日期维度：月份 / 季度 / 月末 | QUARTER、LAST_DAY | [题目](01/L2-09/README.md) |
| L2-10 | L2 | 财务 | 凭证借贷平衡校验 | SUM、CASE WHEN | [题目](01/L2-10/README.md) |
| L3-01 | L3 | ERP | 订单明细宽表（三表连接） | 多表 INNER JOIN、计算列 | [题目](01/L3-01/README.md) |
| L3-02 | L3 | ERP | 客户销售汇总（LEFT JOIN 补零） | LEFT JOIN、IFNULL/COALESCE | [题目](01/L3-02/README.md) |
| L3-03 | L3 | ERP | 采购过原材料的供应商（IN 子查询） | IN 子查询、多表子查询 | [题目](01/L3-03/README.md) |
| L3-04 | L3 | 财务 | 有逾期欠款的客户（EXISTS + 标量子查询） | EXISTS、相关子查询 | [题目](01/L3-04/README.md) |
| L3-05 | L3 | ERP | 呆滞物料清单（NOT EXISTS） | NOT EXISTS、DATE_SUB | [题目](01/L3-05/README.md) |
| L3-06 | L3 | ERP | 安全库存补货建议（标量子查询） | 标量子查询、IFNULL | [题目](01/L3-06/README.md) |
| L3-07 | L3 | ERP | 每个客户的最近一笔订单 | 派生表、MAX | [题目](01/L3-07/README.md) |
| L3-08 | L3 | 财务 | 逾期发票清单与账龄分档 | LEFT JOIN、CASE WHEN 多分支 | [题目](01/L3-08/README.md) |
| L4-01 | L4 | BI | 每个区域销售额 Top2 客户 | CTE、ROW_NUMBER | [题目](01/L4-01/README.md) |
| L4-02 | L4 | BI | ROW_NUMBER / RANK / DENSE_RANK 三者对比 | ROW_NUMBER、RANK | [题目](01/L4-02/README.md) |
| L4-03 | L4 | BI | 月度销售额环比 | LAG、CTE | [题目](01/L4-03/README.md) |
| L4-04 | L4 | BI | 年度累计销售额与占比 | SUM OVER 累计、SUM OVER () 总计 | [题目](01/L4-04/README.md) |
| L4-05 | L4 | BI | 三个月移动平均 | AVG OVER、ROWS BETWEEN | [题目](01/L4-05/README.md) |
| L4-06 | L4 | BI | 客户价值四等分（NTILE） | NTILE、LEFT JOIN 补零 | [题目](01/L4-06/README.md) |
| L4-07 | L4 | BI | Top10 客户及其贡献占比 | 多段 CTE、CROSS JOIN 单行总计 | [题目](01/L4-07/README.md) |
| L4-08 | L4 | BI | 类别内销售额占比与排名 | PARTITION BY 分母、RANK | [题目](01/L4-08/README.md) |
| L5-01 | L5 | 财务 | 应收账款账龄分析（透视） | 条件聚合透视、DATEDIFF | [题目](01/L5-01/README.md) |
| L5-02 | L5 | ERP | 物料 ABC 分类（累计占比） | CTE 多段、SUM OVER 累计 | [题目](01/L5-02/README.md) |
| L5-03 | L5 | MES | 工单达成率与良品率看板 | LEFT JOIN 聚合、NULLIF 防除零 | [题目](01/L5-03/README.md) |
| L5-04 | L5 | ERP | 供应商准时交付率 | 条件聚合、DATEDIFF | [题目](01/L5-04/README.md) |
| L5-05 | L5 | 财务 | 科目发生额与试算平衡表 | WITH ROLLUP、COALESCE 处理合计行 | [题目](01/L5-05/README.md) |
| L5-06 | L5 | ERP | 库存周转天数 | CTE 多段、ABS | [题目](01/L5-06/README.md) |
| L5-07 | L5 | BI | 客户 RFM 分层 | CTE、DATEDIFF + MAX | [题目](01/L5-07/README.md) |
| L5-08 | L5 | MES | 产线日报：产量、良品率与抽检不良率 | 多段 CTE、LEFT JOIN 同粒度聚合 | [题目](01/L5-08/README.md) |

## 答题流程

1. 打开对应题目的 `questions/01/<题号>/README.md`，读业务背景、需求与提示。
2. 在本题录的 `solution.sql` 中写 SQL，并在文件头写清口径说明。
3. 执行：

```bash
bash tools/run-mine.sh              # 跑全部
bash tools/run-mine.sh L3           # 只跑 L3
bash tools/run-mine.sh L5-01        # 只跑某一题
```

4. 结果输出到 `out/results/Lx-nn.tsv` 和 `.csv`，然后对照本题 README 的「自查锚点」检查行数和列数。

## 行数对不上时的排查顺序

1. **多了很多行** → 一对多 JOIN 没加 `DISTINCT` 或没先聚合到同一粒度（典型：明细表 join 明细表）。
2. **少了行** → `LEFT JOIN` 的右表条件写进了 `WHERE`；或者 `INNER JOIN` 把没匹配上的主表行丢了。
3. **差几行** → 状态过滤（是否排除「已取消」）、日期边界（`<` 还是 `<=`）、`NULL` 比较（`<> NULL` 永远不成立）。
4. **正好一半/两倍** → 金额或数量被重复计算（`SUM` 前没去重、税率乘了两次）。
