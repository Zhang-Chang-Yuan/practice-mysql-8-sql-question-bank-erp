# SQL 实战题库 · ERP / MES / BI / 财务（MySQL 8）

**40 道题，5 个难度档，跑在 Docker 里的 MySQL 8 上。题目自己做，包里不含答案。**

每题都是真实业务口径（订单、库存、工单、报工、质检、应收应付、凭证），练两件事：**查得对**，以及**按指定字段导出成表格**。题面给「要什么 + 输出字段 + 提示 + 验收清单」，写法留给你。

## 一、5 分钟起库

```bash
cd docker
docker compose up -d          # 首次启动自动建库 + 建表 + 灌数据（约 20~40 秒）
docker compose ps             # STATUS 显示 healthy 即可
docker exec -it erp-sql-practice mysql -uroot -proot123456 erp
```

```sql
USE erp;
SHOW TABLES;                        -- 19 张表
SELECT COUNT(*) FROM sales_order;   -- 44
SELECT COUNT(*) FROM inventory_txn; -- 240
```

改端口/密码、没有客户端、本地已装 MySQL、中文乱码等见 `docker/README.md`。

## 二、目录结构

```
practice-mysql-8-sql-question-bank-erp/
├── README.md                       ← 本文件
├── schema-and-data-dictionary.md   ← 19 张表字段、行数、逻辑关系、6 条口径（卡住先翻这里）
├── docker/
│   ├── README.md                   ← Docker 部署说明与常见问题
│   ├── docker-compose.yml          ← 一键起库（健康检查 + export 目录挂载）
│   ├── .env.example                ← 复制成 .env 可改端口/密码
│   ├── init/01-schema.sql          ← 19 张表，带字段注释与索引
│   ├── init/02-data.sql            ← 样例数据（2025 全年）
│   └── export/                     ← SELECT ... INTO OUTFILE 的导出目录
├── questions/                      ← 题面（不含答案），按难度一档一个文件
│   ├── L1-basic-queries.md … L5-comprehensive-reports.md
│   └── self-check-anchors.md       ← 每题「结果应该几行」，用来判断自己写对没
├── solutions/
│   ├── L1-01.sql … L5-08.sql       ← 40 个空模板，就在这里写
│   └── README.md                   ← 答题与导出说明
├── tools/
│   └── run-mine.sh                 ← 批量执行你写的 SQL，导出成表格 + 打印行数
└── out/results/                    ← 脚本生成的 tsv / csv（已加入 .gitignore）
```

## 三、题量与分布

| 难度 | 主题 | 题数 | ERP | MES | BI | 财务 | 单题用时 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| L1 | 基础查询（单表） | 6 | 3 | 1 | 1 | 1 | 25 分钟 |
| L2 | 函数与聚合 | 10 | 6 | 1 | 2 | 1 | 35 分钟 |
| L3 | 多表连接与子查询 | 8 | 6 | 0 | 0 | 2 | 45 分钟 |
| L4 | 窗口函数与 CTE | 8 | 0 | 0 | 8 | 0 | 55 分钟 |
| L5 | 综合报表 | 8 | 3 | 2 | 1 | 2 | 70 分钟 |
| 合计 | — | **40** | 18 | 4 | 12 | 6 | — |

难度是叠加的：L2 用 L1 的过滤，L4 用 L2 的聚合，L5 每题都要拆 2~3 步。别跳着做 L5，会卡在「口径怎么定」而不是「语法怎么写」。

## 四、三条学习路线

**A. 零基础补 SQL（7 天）**：D1 做 L1 六题 → D2~D3 做 L2 → D4~D5 做 L3 → D6 做 L4 前四题 → D7 做 L5-01、L5-02。

**B. 面试前突击（3 天）**：L2-02、L2-03、L2-05（聚合三板斧）→ L3-02、L3-04、L3-05（JOIN 与 EXISTS 的差别是高频考点）→ L4-02、L4-03、L4-04（排名/环比/累计必问）→ L5-01（账龄，财务岗必问）。

**C. 按业务线练**：订单 L1-01、L1-04、L2-02、L3-01、L3-07、L4-01、L5-07；库存 L2-04、L3-05、L3-06、L5-02、L5-06；生产 L1-03、L2-07、L5-03、L5-04、L5-08；财务 L2-10、L3-08、L5-01、L5-05。

## 五、40 题总表

| 题号 | 难度 | 域 | 题目 | 主要函数/语法 | 题面 |
| --- | --- | --- | --- | --- | --- |
| L1-01 | L1 | ERP | 客户档案筛选 | WHERE 多条件、ROUND | [题面](questions/L1-basic-queries.md) |
| L1-02 | L1 | ERP | 物料模糊查询与条件优先级 | LIKE、AND/OR 优先级 | [题面](questions/L1-basic-queries.md) |
| L1-03 | L1 | MES | 未完工工单看板 | IN、JOIN | [题面](questions/L1-basic-queries.md) |
| L1-04 | L1 | 财务 | 应收账款初筛 | JOIN、计算列 | [题面](questions/L1-basic-queries.md) |
| L1-05 | L1 | BI | 员工花名册与工龄 | JOIN 部门、DATE_FORMAT | [题面](questions/L1-basic-queries.md) |
| L1-06 | L1 | ERP | 去重与分页 | DISTINCT、LIMIT offset,count | [题面](questions/L1-basic-queries.md) |
| L2-01 | L2 | ERP | 手机号与姓名脱敏 | CONCAT、LEFT | [题面](questions/L2-functions-and-aggregation.md) |
| L2-02 | L2 | BI | 月度销售汇总 | DATE_FORMAT 分组、COUNT DISTINCT | [题面](questions/L2-functions-and-aggregation.md) |
| L2-03 | L2 | ERP | 订单状态月度透视 | SUM(CASE WHEN) 条件聚合、行列转换 | [题面](questions/L2-functions-and-aggregation.md) |
| L2-04 | L2 | ERP | 库存结存金额（NULL 成本兜底） | COALESCE / IFNULL、SUM | [题面](questions/L2-functions-and-aggregation.md) |
| L2-05 | L2 | ERP | 客户订单号合并显示 | GROUP_CONCAT、ORDER BY ... SEPARATOR | [题面](questions/L2-functions-and-aggregation.md) |
| L2-06 | L2 | ERP | 大额供应商筛选（HAVING） | 多表 JOIN、SUM/AVG | [题面](questions/L2-functions-and-aggregation.md) |
| L2-07 | L2 | MES | 产线延期与达成分析 | DATEDIFF、条件聚合 | [题面](questions/L2-functions-and-aggregation.md) |
| L2-08 | L2 | ERP | 装箱数与金额取整 | CEIL、ROUND(x,2) | [题面](questions/L2-functions-and-aggregation.md) |
| L2-09 | L2 | BI | 日期维度：月份 / 季度 / 月末 | QUARTER、LAST_DAY | [题面](questions/L2-functions-and-aggregation.md) |
| L2-10 | L2 | 财务 | 凭证借贷平衡校验 | SUM、CASE WHEN | [题面](questions/L2-functions-and-aggregation.md) |
| L3-01 | L3 | ERP | 订单明细宽表（三表连接） | 多表 INNER JOIN、计算列 | [题面](questions/L3-joins-and-subqueries.md) |
| L3-02 | L3 | ERP | 客户销售汇总（LEFT JOIN 补零） | LEFT JOIN、IFNULL/COALESCE | [题面](questions/L3-joins-and-subqueries.md) |
| L3-03 | L3 | ERP | 采购过原材料的供应商（IN 子查询） | IN 子查询、多表子查询 | [题面](questions/L3-joins-and-subqueries.md) |
| L3-04 | L3 | 财务 | 有逾期欠款的客户（EXISTS + 标量子查询） | EXISTS、相关子查询 | [题面](questions/L3-joins-and-subqueries.md) |
| L3-05 | L3 | ERP | 呆滞物料清单（NOT EXISTS） | NOT EXISTS、DATE_SUB | [题面](questions/L3-joins-and-subqueries.md) |
| L3-06 | L3 | ERP | 安全库存补货建议（标量子查询） | 标量子查询、IFNULL | [题面](questions/L3-joins-and-subqueries.md) |
| L3-07 | L3 | ERP | 每个客户的最近一笔订单 | 派生表、MAX | [题面](questions/L3-joins-and-subqueries.md) |
| L3-08 | L3 | 财务 | 逾期发票清单与账龄分档 | LEFT JOIN、CASE WHEN 多分支 | [题面](questions/L3-joins-and-subqueries.md) |
| L4-01 | L4 | BI | 每个区域销售额 Top2 客户 | CTE、ROW_NUMBER | [题面](questions/L4-window-functions-and-cte.md) |
| L4-02 | L4 | BI | ROW_NUMBER / RANK / DENSE_RANK 三者对比 | ROW_NUMBER、RANK | [题面](questions/L4-window-functions-and-cte.md) |
| L4-03 | L4 | BI | 月度销售额环比 | LAG、CTE | [题面](questions/L4-window-functions-and-cte.md) |
| L4-04 | L4 | BI | 年度累计销售额与占比 | SUM OVER 累计、SUM OVER () 总计 | [题面](questions/L4-window-functions-and-cte.md) |
| L4-05 | L4 | BI | 三个月移动平均 | AVG OVER、ROWS BETWEEN | [题面](questions/L4-window-functions-and-cte.md) |
| L4-06 | L4 | BI | 客户价值四等分（NTILE） | NTILE、LEFT JOIN 补零 | [题面](questions/L4-window-functions-and-cte.md) |
| L4-07 | L4 | BI | Top10 客户及其贡献占比 | 多段 CTE、CROSS JOIN 单行总计 | [题面](questions/L4-window-functions-and-cte.md) |
| L4-08 | L4 | BI | 类别内销售额占比与排名 | PARTITION BY 分母、RANK | [题面](questions/L4-window-functions-and-cte.md) |
| L5-01 | L5 | 财务 | 应收账款账龄分析（透视） | 条件聚合透视、DATEDIFF | [题面](questions/L5-comprehensive-reports.md) |
| L5-02 | L5 | ERP | 物料 ABC 分类（累计占比） | CTE 多段、SUM OVER 累计 | [题面](questions/L5-comprehensive-reports.md) |
| L5-03 | L5 | MES | 工单达成率与良品率看板 | LEFT JOIN 聚合、NULLIF 防除零 | [题面](questions/L5-comprehensive-reports.md) |
| L5-04 | L5 | ERP | 供应商准时交付率 | 条件聚合、DATEDIFF | [题面](questions/L5-comprehensive-reports.md) |
| L5-05 | L5 | 财务 | 科目发生额与试算平衡表 | WITH ROLLUP、COALESCE 处理合计行 | [题面](questions/L5-comprehensive-reports.md) |
| L5-06 | L5 | ERP | 库存周转天数 | CTE 多段、ABS | [题面](questions/L5-comprehensive-reports.md) |
| L5-07 | L5 | BI | 客户 RFM 分层 | CTE、DATEDIFF + MAX | [题面](questions/L5-comprehensive-reports.md) |
| L5-08 | L5 | MES | 产线日报：产量、良品率与抽检不良率 | 多段 CTE、LEFT JOIN 同粒度聚合 | [题面](questions/L5-comprehensive-reports.md) |

## 六、答题流程

1. 打开 `questions/Lx-….md`，读业务背景 + 需求（需求里就写清了**要输出哪些字段**）。
2. 在 `solutions/Lx-nn.sql` 里写，文件头把「口径说明 / 用时 / 卡住的点」填一句。
3. 跑：

```bash
cd tools
./run-mine.sh            # 全部已写的
./run-mine.sh L3         # 只跑 L3
./run-mine.sh L5-01      # 只跑某一题
```

4. 打开 `out/results/Lx-nn.tsv`（或 .csv）看表头、行数，和 `questions/self-check-anchors.md` 对一下。
5. 卡住了再回题面的「提示」，还不行翻 `schema-and-data-dictionary.md` 的字段说明。
6. 一档做完发我，我按「结果对不对、口径写没写清、需求变了还能不能改」三条给意见。

## 七、知识点索引（想专练某个函数，直接查这里）

| 知识点 | 题号 |
| --- | --- |
| 基础过滤 / 排序 | L1-01、L1-02 |
| 分页 / 去重（DISTINCT、LIMIT） | L1-06 |
| ROUND / CEIL / TRUNCATE / MOD | L1-01、L2-08 |
| DATE_FORMAT / LAST_DAY / QUARTER | L1-05、L2-02、L2-09 |
| DATEDIFF（天数差、账龄、逾期） | L1-03、L1-05、L2-07、L3-08、L5-01 |
| 字符串 CONCAT / LEFT / RIGHT / REPEAT / CHAR_LENGTH | L2-01 |
| LIKE 与 AND-OR 优先级 | L1-02 |
| NULL 处理 COALESCE / IFNULL / NULLIF | L2-04、L3-02、L3-06、L5-03、L5-06、L5-08 |
| CASE WHEN（三态与多分支） | L2-03、L3-08、L5-02、L5-03、L5-07 |
| 聚合 SUM / AVG / COUNT / COUNT DISTINCT | L2-02、L2-06、L2-07、L5-04 |
| GROUP_CONCAT | L2-05 |
| HAVING | L2-05、L2-06、L5-01 |
| 条件聚合做行转列（透视） | L2-03、L5-01 |
| INNER JOIN / LEFT JOIN（条件放 ON 还是 WHERE） | L3-01、L3-02、L3-08 |
| IN / EXISTS / NOT EXISTS | L3-03、L3-04、L3-05 |
| 标量子查询、相关子查询 | L3-04、L3-06 |
| 派生表（FROM 子查询） | L3-07 |
| WITH ROLLUP 合计行 | L5-05 |
| CTE（WITH）分步 | L4-01、L4-07、L5-02、L5-06、L5-08 |
| ROW_NUMBER / RANK / DENSE_RANK | L4-01、L4-02、L4-08 |
| LAG（环比、同比） | L4-03 |
| SUM() OVER 累计与占比 | L4-04、L5-02 |
| 移动平均 ROWS BETWEEN | L4-05 |
| NTILE 分位 | L4-06 |
| PARTITION BY 分组占比 | L4-01、L4-08 |
| 账龄分析 / ABC 分类 / 准交率 / 周转 / RFM | L3-08、L5-01、L5-02、L5-04、L5-06、L5-07 |

## 八、几条硬约束（也是我审你的第一眼）

1. 金额一律 `DECIMAL`，不要转 `DOUBLE`；比率/金额输出保留 2 位小数。
2. 统计销售额**必须排除已取消订单**，这是全库统一口径。
3. `GROUP BY` 写全所有非聚合列，不要靠关 `ONLY_FULL_GROUP_BY` 蒙过去。
4. 除法一律 `NULLIF(分母, 0)` 兜底，报表里不允许报错或出现无穷大。
5. 窗口函数不能出现在 `WHERE` 里，要用 CTE 包一层。
6. 只要用了 `LIMIT`，就必须有 `ORDER BY`。

## 九、数据说明

`docker/init/02-data.sql` 是脚本按固定随机种子生成的，覆盖 2025 全年：44 张销售订单 / 150 行明细、24 张采购单、240 条库存流水、30 张工单、81 条报工、46 条质检、63 张应收（含逾期）、57 张凭证（**其中一张借贷差 1200，L2-10 就是让你把它抓出来**）。

数据固定不变，所以 `questions/self-check-anchors.md` 的行数是可靠的校验和；想改数据就改脚本重跑，别直接改库——改了行数就对不上了。

## 十、为什么包里没有答案

你要的是自己写、我给你审。答案一放进来，翻一眼就没了练习价值。所以这里只留「验收标准」和「行数锚点」：**判断对错靠行数和业务常识，写法对错我来看**。写完发我，我指出具体哪一行、哪一步口径有问题，再给改法。
