# L3-多表连接与子查询

> 多表连接与子查询。重点不是写出来，而是判断该用 INNER 还是 LEFT、该用 IN 还是 EXISTS。

| 项目 | 说明 |
| --- | --- |
| 题量 | 8 题 |
| 知识点 | JOIN、IN/EXISTS、相关子查询 |
| 单题建议用时 | 45 分钟 |
| 数据基准日 | 2025-12-31（全库为 2025 全年业务） |
| 答题位置 | `questions/01/L3-xx/solution.sql`，写完用 `tools/run-mine.sh` 批量执行导出 |

## 题目清单

| 题号 | 业务域 | 题目 | 主要函数/语法 | 输出列数 |
| --- | --- | --- | --- | --- |
| L3-01 | ERP | 订单明细宽表（三表连接） | 多表 INNER JOIN、计算列、WHERE 定位 | 10 |
| L3-02 | ERP | 客户销售汇总（LEFT JOIN 补零） | LEFT JOIN、IFNULL/COALESCE、COUNT DISTINCT、条件放 ON 还是 WHERE | 5 |
| L3-03 | ERP | 采购过原材料的供应商（IN 子查询） | IN 子查询、多表子查询、去重 | 3 |
| L3-04 | 财务 | 有逾期欠款的客户（EXISTS + 标量子查询） | EXISTS、相关子查询、标量子查询、SUM | 4 |
| L3-05 | ERP | 呆滞物料清单（NOT EXISTS） | NOT EXISTS、DATE_SUB、LEFT JOIN 求结存 | 4 |
| L3-06 | ERP | 安全库存补货建议（标量子查询） | 标量子查询、IFNULL、CASE WHEN、CONCAT | 7 |
| L3-07 | ERP | 每个客户的最近一笔订单 | 派生表、MAX、自连接式回连 | 4 |
| L3-08 | 财务 | 逾期发票清单与账龄分档 | LEFT JOIN、CASE WHEN 多分支、DATEDIFF、NULL 显示 | 6 |

> 每题都只给「要什么」，不给写法。卡住了先翻 `schema-and-data-dictionary.md` 的字段说明，再回来看提示。

## 题目链接

- [L3-01 订单明细宽表（三表连接）](01/L3-01/README.md)
- [L3-02 客户销售汇总（LEFT JOIN 补零）](01/L3-02/README.md)
- [L3-03 采购过原材料的供应商（IN 子查询）](01/L3-03/README.md)
- [L3-04 有逾期欠款的客户（EXISTS + 标量子查询）](01/L3-04/README.md)
- [L3-05 呆滞物料清单（NOT EXISTS）](01/L3-05/README.md)
- [L3-06 安全库存补货建议（标量子查询）](01/L3-06/README.md)
- [L3-07 每个客户的最近一笔订单](01/L3-07/README.md)
- [L3-08 逾期发票清单与账龄分档](01/L3-08/README.md)
