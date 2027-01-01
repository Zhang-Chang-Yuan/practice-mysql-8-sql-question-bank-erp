# L2-函数与聚合

> 开始用函数：字符串裁剪、日期格式化、NULL 兜底、条件聚合。这一档是 SQL 从「能查」到「能算」的分水岭。

| 项目 | 说明 |
| --- | --- |
| 题量 | 10 题 |
| 知识点 | 字符串/日期/数值/NULL 函数 + GROUP BY |
| 单题建议用时 | 35 分钟 |
| 数据基准日 | 2025-12-31（全库为 2025 全年业务） |
| 答题位置 | `questions/01/L2-xx/solution.sql`，写完用 `tools/run-mine.sh` 批量执行导出 |

## 题目清单

| 题号 | 业务域 | 题目 | 主要函数/语法 | 输出列数 |
| --- | --- | --- | --- | --- |
| L2-01 | ERP | 手机号与姓名脱敏 | CONCAT、LEFT、RIGHT、REPEAT、CHAR_LENGTH | 6 |
| L2-02 | BI | 月度销售汇总 | DATE_FORMAT 分组、COUNT DISTINCT、SUM 计算列、ROUND | 5 |
| L2-03 | ERP | 订单状态月度透视 | SUM(CASE WHEN) 条件聚合、行列转换、GROUP BY | 6 |
| L2-04 | ERP | 库存结存金额（NULL 成本兜底） | COALESCE / IFNULL、SUM、HAVING、NULL 语义 | 6 |
| L2-05 | ERP | 客户订单号合并显示 | GROUP_CONCAT、ORDER BY ... SEPARATOR、MIN/MAX、HAVING | 5 |
| L2-06 | ERP | 大额供应商筛选（HAVING） | 多表 JOIN、SUM/AVG、HAVING、COUNT DISTINCT | 6 |
| L2-07 | MES | 产线延期与达成分析 | DATEDIFF、条件聚合、AVG 忽略 NULL、MAX | 5 |
| L2-08 | ERP | 装箱数与金额取整 | CEIL、ROUND(x,2)、TRUNCATE、ROUND(x,-1)、MOD | 8 |
| L2-09 | BI | 日期维度：月份 / 季度 / 月末 | QUARTER、LAST_DAY、DAY、CONCAT、YEAR | 5 |
| L2-10 | 财务 | 凭证借贷平衡校验 | SUM、CASE WHEN、ABS、GROUP BY 期间 | 6 |

> 每题都只给「要什么」，不给写法。卡住了先翻 `schema-and-data-dictionary.md` 的字段说明，再回来看提示。

## 题目链接

- [L2-01 手机号与姓名脱敏](01/L2-01/README.md)
- [L2-02 月度销售汇总](01/L2-02/README.md)
- [L2-03 订单状态月度透视](01/L2-03/README.md)
- [L2-04 库存结存金额（NULL 成本兜底）](01/L2-04/README.md)
- [L2-05 客户订单号合并显示](01/L2-05/README.md)
- [L2-06 大额供应商筛选（HAVING）](01/L2-06/README.md)
- [L2-07 产线延期与达成分析](01/L2-07/README.md)
- [L2-08 装箱数与金额取整](01/L2-08/README.md)
- [L2-09 日期维度：月份 / 季度 / 月末](01/L2-09/README.md)
- [L2-10 凭证借贷平衡校验](01/L2-10/README.md)
