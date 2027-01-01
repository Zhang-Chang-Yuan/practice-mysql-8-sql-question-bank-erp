# L1-基础查询

> 只查一张表就能完成，练的是「选字段 + 过滤 + 排序 + 分页」这些每天都用的动作。先把中文别名写顺，导出表格就是它。

| 项目 | 说明 |
| --- | --- |
| 题量 | 6 题 |
| 知识点 | 单表筛选、排序、分页、简单函数 |
| 单题建议用时 | 25 分钟 |
| 数据基准日 | 2025-12-31（全库为 2025 全年业务） |
| 答题位置 | `questions/01/L1-xx/solution.sql`，写完用 `tools/run-mine.sh` 批量执行导出 |

## 题目清单

| 题号 | 业务域 | 题目 | 主要函数/语法 | 输出列数 |
| --- | --- | --- | --- | --- |
| L1-01 | ERP | 客户档案筛选 | WHERE 多条件、ROUND、DATE_FORMAT、ORDER BY | 6 |
| L1-02 | ERP | 物料模糊查询与条件优先级 | LIKE、AND/OR 优先级、括号分组、LIMIT | 6 |
| L1-03 | MES | 未完工工单看板 | IN、JOIN、NULLIF 防除零、ROUND、DATEDIFF | 8 |
| L1-04 | 财务 | 应收账款初筛 | JOIN、计算列、WHERE 过滤、ORDER BY 别名、LIMIT | 7 |
| L1-05 | BI | 员工花名册与工龄 | JOIN 部门、DATE_FORMAT、DATEDIFF、ROUND | 7 |
| L1-06 | ERP | 去重与分页 | DISTINCT、LIMIT offset,count、分页 | 2 |

> 每题都只给「要什么」，不给写法。卡住了先翻 `schema-and-data-dictionary.md` 的字段说明，再回来看提示。

## 题目链接

- [L1-01 客户档案筛选](01/L1-01/README.md)
- [L1-02 物料模糊查询与条件优先级](01/L1-02/README.md)
- [L1-03 未完工工单看板](01/L1-03/README.md)
- [L1-04 应收账款初筛](01/L1-04/README.md)
- [L1-05 员工花名册与工龄](01/L1-05/README.md)
- [L1-06 去重与分页](01/L1-06/README.md)
