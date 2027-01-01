# L4-窗口函数与CTE

> 窗口函数与 CTE。排名、环比、累计、分区占比，是做报表绕不过去的一组能力。

| 项目 | 说明 |
| --- | --- |
| 题量 | 8 题 |
| 知识点 | ROW_NUMBER/LAG/累计/分区占比 |
| 单题建议用时 | 55 分钟 |
| 数据基准日 | 2025-12-31（全库为 2025 全年业务） |
| 答题位置 | `questions/01/L4-xx/solution.sql`，写完用 `tools/run-mine.sh` 批量执行导出 |

## 题目清单

| 题号 | 业务域 | 题目 | 主要函数/语法 | 输出列数 |
| --- | --- | --- | --- | --- |
| L4-01 | BI | 每个区域销售额 Top2 客户 | CTE、ROW_NUMBER、PARTITION BY、窗口 + 聚合 | 4 |
| L4-02 | BI | ROW_NUMBER / RANK / DENSE_RANK 三者对比 | ROW_NUMBER、RANK、DENSE_RANK、并列名次 | 5 |
| L4-03 | BI | 月度销售额环比 | LAG、CTE、环比公式、NULL 传播 | 4 |
| L4-04 | BI | 年度累计销售额与占比 | SUM OVER 累计、SUM OVER () 总计、窗口帧 | 4 |
| L4-05 | BI | 三个月移动平均 | AVG OVER、ROWS BETWEEN、移动平均 | 3 |
| L4-06 | BI | 客户价值四等分（NTILE） | NTILE、LEFT JOIN 补零、分位分组 | 3 |
| L4-07 | BI | Top10 客户及其贡献占比 | 多段 CTE、CROSS JOIN 单行总计、累计占比 | 4 |
| L4-08 | BI | 类别内销售额占比与排名 | PARTITION BY 分母、RANK、窗口占比 | 5 |

> 每题都只给「要什么」，不给写法。卡住了先翻 `schema-and-data-dictionary.md` 的字段说明，再回来看提示。

## 题目链接

- [L4-01 每个区域销售额 Top2 客户](01/L4-01/README.md)
- [L4-02 ROW_NUMBER / RANK / DENSE_RANK 三者对比](01/L4-02/README.md)
- [L4-03 月度销售额环比](01/L4-03/README.md)
- [L4-04 年度累计销售额与占比](01/L4-04/README.md)
- [L4-05 三个月移动平均](01/L4-05/README.md)
- [L4-06 客户价值四等分（NTILE）](01/L4-06/README.md)
- [L4-07 Top10 客户及其贡献占比](01/L4-07/README.md)
- [L4-08 类别内销售额占比与排名](01/L4-08/README.md)
