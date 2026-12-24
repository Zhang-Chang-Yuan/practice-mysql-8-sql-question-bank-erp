# 表结构与数据字典

库名 `erp`，MySQL 8.0，字符集 `utf8mb4`，共 **19 张表**。为方便练习，**不建物理外键**，键关系见文末「逻辑关系」。

## 一、表清单

| 表名 | 中文名 | 行数 | 主要用途 |
| --- | --- | --- | --- |
| `ap_invoice` | 应付发票 | 30 | 应付：金额、已付 |
| `ar_invoice` | 应收发票 | 63 | 应收：开票日、到期日、金额、已收（账龄） |
| `chart_of_account` | 会计科目 | 22 | 科目：类型、余额方向 |
| `customer` | 客户档案 | 24 | 客户主数据、信用等级与额度 |
| `dept` | 部门 | 13 | 部门层级、成本中心 |
| `emp` | 员工 | 30 | 员工、薪资、部门归属 |
| `gl_entry` | 凭证明细 | 144 | 分录：借贷金额、辅助部门 |
| `gl_voucher` | 凭证头 | 57 | 凭证头：期间、类型、审核状态 |
| `inventory_txn` | 库存流水 | 240 | 出入库流水，qty 正入负出（结存、周转、呆滞） |
| `material` | 物料主数据 | 30 | 物料主数据、标准成本、安全库存 |
| `production_report` | 生产报工 | 81 | 按日按人报工：良品、报废、工时 |
| `purchase_order` | 采购订单 | 24 | 采购单：承诺交期 vs 实际收货日（准交率） |
| `purchase_order_item` | 采购订单明细 | 60 | 采购行：数量、含税单价 |
| `quality_inspect` | 质量检验 | 46 | 抽检：抽检数、不良数、缺陷代码 |
| `sales_order` | 销售订单（头） | 44 | 销售订单头：客户、日期、状态 |
| `sales_order_item` | 销售订单明细 | 150 | 订单行：物料、数量、单价、折扣、税率 |
| `supplier` | 供应商 | 12 | 供应商、账期、评级 |
| `warehouse` | 仓库 | 5 | 仓库档案 |
| `work_order` | 生产工单 | 30 | 工单：计划/完工数、交期、产线 |

## 二、字段明细

### `ap_invoice` 应付发票（30 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `ap_id` | int | 否 | 发票ID |
| `ap_no` | varchar(30) | 否 | 发票号 |
| `sup_id` | int | 否 | 供应商ID |
| `invoice_date` | date | 否 | 开票日期 |
| `due_date` | date | 否 | 到期日 |
| `amount` | decimal(14,2) | 否 | 发票金额 |
| `paid_amount` | decimal(14,2) | 否 | 已付金额 |
| `status` | varchar(10) | 否 | 未付/部分付款/已付 |

### `ar_invoice` 应收发票（63 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `ar_id` | int | 否 | 发票ID |
| `ar_no` | varchar(30) | 否 | 发票号 |
| `cust_id` | int | 否 | 客户ID |
| `so_id` | int | 是 | 关联销售订单（可空） |
| `invoice_date` | date | 否 | 开票日期 |
| `due_date` | date | 否 | 到期日 |
| `amount` | decimal(14,2) | 否 | 发票金额 |
| `received_amount` | decimal(14,2) | 否 | 已收金额 |
| `status` | varchar(10) | 否 | 未收/部分收款/已收 |

### `chart_of_account` 会计科目（22 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `account_code` | varchar(10) | 否 | 科目编码 |
| `account_name` | varchar(50) | 否 | 科目名称 |
| `acc_type` | varchar(10) | 否 | 资产/负债/权益/成本/损益 |
| `direction` | varchar(4) | 否 | 借/贷（余额方向） |

### `customer` 客户档案（24 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `cust_id` | int | 否 | 客户ID |
| `cust_code` | varchar(20) | 否 | 客户编码 |
| `cust_name` | varchar(80) | 否 | 客户名称 |
| `region` | varchar(20) | 否 | 区域 |
| `cust_level` | char(1) | 否 | 信用等级 A/B/C |
| `credit_limit` | decimal(14,2) | 否 | 信用额度 |
| `contact` | varchar(30) | 是 | 联系人 |
| `phone` | varchar(20) | 是 | 联系电话 |
| `create_date` | date | 否 | 建档日期 |

### `dept` 部门（13 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `dept_id` | int | 否 | 部门ID |
| `dept_name` | varchar(50) | 否 | 部门名称 |
| `parent_id` | int | 是 | 上级部门 |
| `cost_center` | varchar(20) | 否 | 成本中心 |

### `emp` 员工（30 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `emp_id` | int | 否 | 员工ID |
| `emp_no` | varchar(20) | 否 | 工号 |
| `emp_name` | varchar(50) | 否 | 姓名 |
| `dept_id` | int | 否 | 部门ID |
| `position` | varchar(30) | 否 | 岗位 |
| `hire_date` | date | 否 | 入职日期 |
| `salary` | decimal(12,2) | 否 | 月薪 |
| `phone` | varchar(20) | 是 | 手机号 |
| `status` | varchar(10) | 否 | 在职/离职 |

### `gl_entry` 凭证明细（144 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `entry_id` | int | 否 | 分录ID |
| `voucher_id` | int | 否 | 凭证ID |
| `account_code` | varchar(10) | 否 | 科目编码 |
| `dept_id` | int | 是 | 部门（辅助核算） |
| `debit` | decimal(14,2) | 否 | 借方 |
| `credit` | decimal(14,2) | 否 | 贷方 |

### `gl_voucher` 凭证头（57 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `voucher_id` | int | 否 | 凭证ID |
| `voucher_no` | varchar(30) | 否 | 凭证号 |
| `voucher_date` | date | 否 | 凭证日期 |
| `period` | char(7) | 否 | 会计期间 yyyy-MM |
| `voucher_type` | varchar(4) | 否 | 记/收/付/转 |
| `summary` | varchar(100) | 否 | 摘要 |
| `status` | varchar(10) | 否 | 已审核/未审核 |

### `inventory_txn` 库存流水（240 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `txn_id` | int | 否 | 流水ID |
| `txn_no` | varchar(30) | 否 | 流水号 |
| `txn_date` | date | 否 | 业务日期 |
| `wh_id` | int | 否 | 仓库ID |
| `mat_id` | int | 否 | 物料ID |
| `txn_type` | varchar(10) | 否 | IN入库/OUT出库/ADJ调整 |
| `qty` | int | 否 | 数量（IN正、OUT负） |
| `unit_cost` | decimal(12,2) | 是 | 单位成本（可能为空） |
| `ref_no` | varchar(30) | 是 | 来源单号 |

### `material` 物料主数据（30 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `mat_id` | int | 否 | 物料ID |
| `mat_code` | varchar(20) | 否 | 物料编码 |
| `mat_name` | varchar(80) | 否 | 物料名称 |
| `category` | varchar(20) | 否 | 类别：原材料/半成品/成品 |
| `unit` | varchar(10) | 否 | 单位 |
| `std_cost` | decimal(12,2) | 否 | 标准成本 |
| `sale_price` | decimal(12,2) | 否 | 标准售价 |
| `safety_stock` | int | 否 | 安全库存 |
| `pack_qty` | int | 否 | 每箱数量 |

### `production_report` 生产报工（81 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `rpt_id` | int | 否 | 报工ID |
| `wo_id` | int | 否 | 工单ID |
| `report_date` | date | 否 | 报工日期 |
| `emp_id` | int | 否 | 报工人 |
| `good_qty` | int | 否 | 良品数 |
| `scrap_qty` | int | 否 | 报废数 |
| `work_hours` | decimal(6,2) | 否 | 工时 |

### `purchase_order` 采购订单（24 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `po_id` | int | 否 | 采购单ID |
| `po_no` | varchar(30) | 否 | 采购单号 |
| `sup_id` | int | 否 | 供应商ID |
| `order_date` | date | 否 | 下单日期 |
| `promise_date` | date | 否 | 承诺交期 |
| `receive_date` | date | 是 | 实际收货日期（未收货为 NULL） |
| `status` | varchar(10) | 否 | 待收货/已收货/已取消 |
| `buyer_id` | int | 否 | 采购员ID |

### `purchase_order_item` 采购订单明细（60 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `poi_id` | int | 否 | 明细ID |
| `po_id` | int | 否 | 采购单ID |
| `mat_id` | int | 否 | 物料ID |
| `qty` | int | 否 | 数量 |
| `unit_price` | decimal(12,2) | 否 | 含税单价 |
| `tax_rate` | decimal(5,4) | 否 | 税率 |

### `quality_inspect` 质量检验（46 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `qi_id` | int | 否 | 检验ID |
| `wo_id` | int | 否 | 工单ID |
| `inspect_date` | date | 否 | 检验日期 |
| `inspect_type` | varchar(10) | 否 | 首检/巡检/终检 |
| `sample_qty` | int | 否 | 抽检数 |
| `defect_qty` | int | 否 | 不良数 |
| `defect_code` | varchar(20) | 是 | 缺陷代码（无不良为 NULL） |

### `sales_order` 销售订单（头）（44 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `so_id` | int | 否 | 订单ID |
| `so_no` | varchar(30) | 否 | 订单号 |
| `cust_id` | int | 否 | 客户ID |
| `order_date` | date | 否 | 下单日期 |
| `status` | varchar(10) | 否 | 待发货/已发货/已完成/已取消 |
| `salesman_id` | int | 否 | 业务员ID |
| `remark` | varchar(100) | 是 | 备注 |

### `sales_order_item` 销售订单明细（150 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `soi_id` | int | 否 | 明细ID |
| `so_id` | int | 否 | 订单ID |
| `mat_id` | int | 否 | 物料ID |
| `qty` | int | 否 | 数量 |
| `unit_price` | decimal(12,2) | 否 | 单价 |
| `discount_rate` | decimal(5,4) | 否 | 折扣率 0.05=5% |
| `tax_rate` | decimal(5,4) | 否 | 税率 |

### `supplier` 供应商（12 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `sup_id` | int | 否 | 供应商ID |
| `sup_code` | varchar(20) | 否 | 供应商编码 |
| `sup_name` | varchar(80) | 否 | 供应商名称 |
| `region` | varchar(20) | 否 | 区域 |
| `pay_terms` | int | 否 | 账期(天) |
| `rating` | char(1) | 否 | 评级 A/B/C |

### `warehouse` 仓库（5 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `wh_id` | int | 否 | 仓库ID |
| `wh_code` | varchar(20) | 否 | 仓库编码 |
| `wh_name` | varchar(50) | 否 | 仓库名称 |
| `wh_type` | varchar(20) | 否 | 原料仓/成品仓/半成品仓/不良品仓 |

### `work_order` 生产工单（30 行）

| 字段 | 类型 | 可空 | 说明 |
| --- | --- | --- | --- |
| `wo_id` | int | 否 | 工单ID |
| `wo_no` | varchar(30) | 否 | 工单号 |
| `mat_id` | int | 否 | 产出物料 |
| `line_name` | varchar(20) | 否 | 产线 |
| `plan_qty` | int | 否 | 计划数量 |
| `actual_qty` | int | 否 | 已完工数量 |
| `start_date` | date | 否 | 计划开工 |
| `due_date` | date | 否 | 计划完工 |
| `finish_date` | date | 是 | 实际完工日期 |
| `status` | varchar(10) | 否 | 未开工/进行中/已完工/已关闭 |

## 三、逻辑关系（练习时按这个连表）

```
customer 1 ── n sales_order 1 ── n sales_order_item n ── 1 material
customer 1 ── n ar_invoice  0..1 ── sales_order
supplier 1 ── n purchase_order 1 ── n purchase_order_item n ── 1 material
material 1 ── n inventory_txn n ── 1 warehouse
material 1 ── n work_order 1 ── n production_report n ── 1 emp
work_order 1 ── n quality_inspect
dept 1 ── n emp ；dept.parent_id 自关联（树）
supplier 1 ── n ap_invoice
gl_voucher 1 ── n gl_entry n ── 1 chart_of_account ；gl_entry.dept_id ── dept
```

## 四、必须先知道的 6 个口径

1. **时间范围**：全库业务发生在 2025-01-01 ~ 2025-12-31，账龄、逾期、呆滞的**基准日统一为 2025-12-31**。
2. **金额**：全部 `DECIMAL`，销售金额口径 = `qty * unit_price * (1 - discount_rate)`；采购 `unit_price` 已含税，不要再乘税率。
3. **库存**：`inventory_txn.qty` 入库为正、出库为负，所以结存就是 `SUM(qty)`，出库金额要取 `ABS(qty)`。
4. **状态**：销售订单 4 种状态（已完成/已发货/待发货/已取消），统计销售额时**一律排除已取消**。
5. **工单**：`actual_qty` 是已完工数，`finish_date` 为空表示未完工，判断延期必须先判空。
6. **凭证**：借贷必须逐张平衡；库里故意留了一张借贷差 1200 的凭证（V0057）给你练校验。

