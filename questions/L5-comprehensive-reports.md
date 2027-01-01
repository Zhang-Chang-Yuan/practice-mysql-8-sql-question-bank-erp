# L5-综合报表

> 综合报表题：一个需求要拆成 2~3 步，口径要自己定清楚（账龄边界、库存近似、分层规则）。

| 项目 | 说明 |
| --- | --- |
| 题量 | 8 题 |
| 知识点 | 财务/库存/生产综合口径，多步 CTE |
| 单题建议用时 | 70 分钟 |
| 数据基准日 | 2025-12-31（全库为 2025 全年业务） |
| 答题位置 | `questions/01/L5-xx/solution.sql`，写完用 `tools/run-mine.sh` 批量执行导出 |

## 题目清单

| 题号 | 业务域 | 题目 | 主要函数/语法 | 输出列数 |
| --- | --- | --- | --- | --- |
| L5-01 | 财务 | 应收账款账龄分析（透视） | 条件聚合透视、DATEDIFF、CASE、HAVING | 7 |
| L5-02 | ERP | 物料 ABC 分类（累计占比） | CTE 多段、SUM OVER 累计、CASE 分档 | 5 |
| L5-03 | MES | 工单达成率与良品率看板 | LEFT JOIN 聚合、NULLIF 防除零、IFNULL、CASE 三态 | 12 |
| L5-04 | ERP | 供应商准时交付率 | 条件聚合、DATEDIFF、AVG/MAX、比率计算 | 7 |
| L5-05 | 财务 | 科目发生额与试算平衡表 | WITH ROLLUP、COALESCE 处理合计行、CASE 方向、SUM | 7 |
| L5-06 | ERP | 库存周转天数 | CTE 多段、ABS、COALESCE、NULLIF | 6 |
| L5-07 | BI | 客户 RFM 分层 | CTE、DATEDIFF + MAX、CASE 多条件、RANK | 6 |
| L5-08 | MES | 产线日报：产量、良品率与抽检不良率 | 多段 CTE、LEFT JOIN 同粒度聚合、NULLIF、IFNULL | 9 |

> 每题都只给「要什么」，不给写法。卡住了先翻 `schema-and-data-dictionary.md` 的字段说明，再回来看提示。

## 题目链接

- [L5-01 应收账款账龄分析（透视）](01/L5-01/README.md)
- [L5-02 物料 ABC 分类（累计占比）](01/L5-02/README.md)
- [L5-03 工单达成率与良品率看板](01/L5-03/README.md)
- [L5-04 供应商准时交付率](01/L5-04/README.md)
- [L5-05 科目发生额与试算平衡表](01/L5-05/README.md)
- [L5-06 库存周转天数](01/L5-06/README.md)
- [L5-07 客户 RFM 分层](01/L5-07/README.md)
- [L5-08 产线日报：产量、良品率与抽检不良率](01/L5-08/README.md)
