# L2-07 产线延期与达成分析

> 期：`01` ｜ 出题范围：`questions/L2-functions-and-aggregation.md` ｜ [返回题目索引](../../index.md)

**业务域**：MES　**涉及**：DATEDIFF、条件聚合、AVG 忽略 NULL、MAX　**输出列数**：5

## 业务背景

生产周会要看各产线的延期情况，找出拖期的产线。

## 需求

1. 只统计 已完工 与 已关闭 的工单。
2. 按产线输出：工单数、延期工单数（实际完工 > 计划完工）、平均延期天数、最长延期天数。
3. 延期天数用 DATEDIFF(finish_date, due_date)；未延期的工单不参与平均（AVG 自动忽略 NULL）。
4. 按平均延期天数降序。

## 提示

AVG(CASE WHEN finish_date > due_date THEN DATEDIFF(finish_date, due_date) END)——没有 ELSE，未延期返回 NULL，正好被 AVG 跳过。

## 验收清单（写完自己打勾）

- [ ] 列名、列顺序与需求完全一致（导出后表头就是交付物的一部分）
- [ ] 结果行数与本题「自查锚点」对得上；对不上先查过滤条件，再查 JOIN 是否放大行数
- [ ] 金额、比率保留 2 位小数；除以 0 的场景没有报错（NULLIF 兜底）
- [ ] 一条 SQL 完成，没有建临时表、没有手工改数
- [ ] 只要用了 LIMIT，就一定写了 ORDER BY
- [ ] 在 SQL 文件顶部用注释写清你采用的口径（例如账龄边界、是否排除已取消）

---

## 自查锚点

| 题号 | 题目 | 结果行数 | 输出列数 |
| --- | --- | --- | --- |
| L2-07 | 产线延期与达成分析 | 5 | 5 |

- 答题文件：`./solution.sql`
- 单项运行：`bash tools/run-mine.sh L2-07`
