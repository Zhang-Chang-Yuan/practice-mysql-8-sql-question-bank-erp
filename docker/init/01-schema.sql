-- =============================================================
-- 设计模式不用，这里是 SQL 练习库：ERP / MES / BI / 财务 一体化样例库
-- 适用：MySQL 8.0（窗口函数、CTE 需要 8.0+）
-- 字符集：utf8mb4；金额：DECIMAL(14,2)
-- 说明：为方便练习，不建物理外键，键关系见`schema-and-data-dictionary.md`
-- =============================================================
DROP DATABASE IF EXISTS erp;
CREATE DATABASE erp DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE erp;

-- 1. 部门
CREATE TABLE dept (
  dept_id      INT          NOT NULL COMMENT '部门ID',
  dept_name    VARCHAR(50)  NOT NULL COMMENT '部门名称',
  parent_id    INT          NULL     COMMENT '上级部门',
  cost_center  VARCHAR(20)  NOT NULL COMMENT '成本中心',
  PRIMARY KEY (dept_id)
) ENGINE=InnoDB COMMENT='部门';

-- 2. 员工
CREATE TABLE emp (
  emp_id     INT          NOT NULL COMMENT '员工ID',
  emp_no     VARCHAR(20)  NOT NULL COMMENT '工号',
  emp_name   VARCHAR(50)  NOT NULL COMMENT '姓名',
  dept_id    INT          NOT NULL COMMENT '部门ID',
  position   VARCHAR(30)  NOT NULL COMMENT '岗位',
  hire_date  DATE         NOT NULL COMMENT '入职日期',
  salary     DECIMAL(12,2) NOT NULL COMMENT '月薪',
  phone      VARCHAR(20)  NULL     COMMENT '手机号',
  status     VARCHAR(10)  NOT NULL DEFAULT '在职' COMMENT '在职/离职',
  PRIMARY KEY (emp_id),
  UNIQUE KEY uk_emp_no (emp_no),
  KEY idx_emp_dept (dept_id)
) ENGINE=InnoDB COMMENT='员工';

-- 3. 客户
CREATE TABLE customer (
  cust_id       INT          NOT NULL COMMENT '客户ID',
  cust_code     VARCHAR(20)  NOT NULL COMMENT '客户编码',
  cust_name     VARCHAR(80)  NOT NULL COMMENT '客户名称',
  region        VARCHAR(20)  NOT NULL COMMENT '区域',
  cust_level    CHAR(1)      NOT NULL COMMENT '信用等级 A/B/C',
  credit_limit  DECIMAL(14,2) NOT NULL COMMENT '信用额度',
  contact       VARCHAR(30)  NULL     COMMENT '联系人',
  phone         VARCHAR(20)  NULL     COMMENT '联系电话',
  create_date   DATE         NOT NULL COMMENT '建档日期',
  PRIMARY KEY (cust_id),
  UNIQUE KEY uk_cust_code (cust_code),
  KEY idx_cust_region (region)
) ENGINE=InnoDB COMMENT='客户档案';

-- 4. 供应商
CREATE TABLE supplier (
  sup_id      INT          NOT NULL COMMENT '供应商ID',
  sup_code    VARCHAR(20)  NOT NULL COMMENT '供应商编码',
  sup_name    VARCHAR(80)  NOT NULL COMMENT '供应商名称',
  region      VARCHAR(20)  NOT NULL COMMENT '区域',
  pay_terms   INT          NOT NULL COMMENT '账期(天)',
  rating      CHAR(1)      NOT NULL COMMENT '评级 A/B/C',
  PRIMARY KEY (sup_id),
  UNIQUE KEY uk_sup_code (sup_code)
) ENGINE=InnoDB COMMENT='供应商';

-- 5. 物料
CREATE TABLE material (
  mat_id        INT          NOT NULL COMMENT '物料ID',
  mat_code      VARCHAR(20)  NOT NULL COMMENT '物料编码',
  mat_name      VARCHAR(80)  NOT NULL COMMENT '物料名称',
  category      VARCHAR(20)  NOT NULL COMMENT '类别：原材料/半成品/成品',
  unit          VARCHAR(10)  NOT NULL COMMENT '单位',
  std_cost      DECIMAL(12,2) NOT NULL COMMENT '标准成本',
  sale_price    DECIMAL(12,2) NOT NULL COMMENT '标准售价',
  safety_stock  INT          NOT NULL COMMENT '安全库存',
  pack_qty      INT          NOT NULL COMMENT '每箱数量',
  PRIMARY KEY (mat_id),
  UNIQUE KEY uk_mat_code (mat_code),
  KEY idx_mat_cat (category)
) ENGINE=InnoDB COMMENT='物料主数据';

-- 6. 仓库
CREATE TABLE warehouse (
  wh_id    INT         NOT NULL COMMENT '仓库ID',
  wh_code  VARCHAR(20) NOT NULL COMMENT '仓库编码',
  wh_name  VARCHAR(50) NOT NULL COMMENT '仓库名称',
  wh_type  VARCHAR(20) NOT NULL COMMENT '原料仓/成品仓/半成品仓/不良品仓',
  PRIMARY KEY (wh_id)
) ENGINE=InnoDB COMMENT='仓库';

-- 7. 销售订单（头）
CREATE TABLE sales_order (
  so_id       INT          NOT NULL COMMENT '订单ID',
  so_no       VARCHAR(30)  NOT NULL COMMENT '订单号',
  cust_id     INT          NOT NULL COMMENT '客户ID',
  order_date  DATE         NOT NULL COMMENT '下单日期',
  status      VARCHAR(10)  NOT NULL COMMENT '待发货/已发货/已完成/已取消',
  salesman_id INT          NOT NULL COMMENT '业务员ID',
  remark      VARCHAR(100) NULL     COMMENT '备注',
  PRIMARY KEY (so_id),
  UNIQUE KEY uk_so_no (so_no),
  KEY idx_so_cust (cust_id),
  KEY idx_so_date (order_date)
) ENGINE=InnoDB COMMENT='销售订单';

-- 8. 销售订单明细
CREATE TABLE sales_order_item (
  soi_id        INT          NOT NULL COMMENT '明细ID',
  so_id         INT          NOT NULL COMMENT '订单ID',
  mat_id        INT          NOT NULL COMMENT '物料ID',
  qty           INT          NOT NULL COMMENT '数量',
  unit_price    DECIMAL(12,2) NOT NULL COMMENT '单价',
  discount_rate DECIMAL(5,4) NOT NULL DEFAULT 0 COMMENT '折扣率 0.05=5%',
  tax_rate      DECIMAL(5,4) NOT NULL DEFAULT 0.13 COMMENT '税率',
  PRIMARY KEY (soi_id),
  KEY idx_soi_so (so_id),
  KEY idx_soi_mat (mat_id)
) ENGINE=InnoDB COMMENT='销售订单明细';

-- 9. 采购订单
CREATE TABLE purchase_order (
  po_id          INT          NOT NULL COMMENT '采购单ID',
  po_no          VARCHAR(30)  NOT NULL COMMENT '采购单号',
  sup_id         INT          NOT NULL COMMENT '供应商ID',
  order_date     DATE         NOT NULL COMMENT '下单日期',
  promise_date   DATE         NOT NULL COMMENT '承诺交期',
  receive_date   DATE         NULL     COMMENT '实际收货日期（未收货为 NULL）',
  status         VARCHAR(10)  NOT NULL COMMENT '待收货/已收货/已取消',
  buyer_id       INT          NOT NULL COMMENT '采购员ID',
  PRIMARY KEY (po_id),
  UNIQUE KEY uk_po_no (po_no),
  KEY idx_po_sup (sup_id)
) ENGINE=InnoDB COMMENT='采购订单';

-- 10. 采购订单明细
CREATE TABLE purchase_order_item (
  poi_id     INT          NOT NULL COMMENT '明细ID',
  po_id      INT          NOT NULL COMMENT '采购单ID',
  mat_id     INT          NOT NULL COMMENT '物料ID',
  qty        INT          NOT NULL COMMENT '数量',
  unit_price DECIMAL(12,2) NOT NULL COMMENT '含税单价',
  tax_rate   DECIMAL(5,4) NOT NULL DEFAULT 0.13 COMMENT '税率',
  PRIMARY KEY (poi_id),
  KEY idx_poi_po (po_id)
) ENGINE=InnoDB COMMENT='采购订单明细';

-- 11. 库存流水（一张表搞定出入库，正数入库、负数出库）
CREATE TABLE inventory_txn (
  txn_id    INT          NOT NULL COMMENT '流水ID',
  txn_no    VARCHAR(30)  NOT NULL COMMENT '流水号',
  txn_date  DATE         NOT NULL COMMENT '业务日期',
  wh_id     INT          NOT NULL COMMENT '仓库ID',
  mat_id    INT          NOT NULL COMMENT '物料ID',
  txn_type  VARCHAR(10)  NOT NULL COMMENT 'IN入库/OUT出库/ADJ调整',
  qty       INT          NOT NULL COMMENT '数量（IN正、OUT负）',
  unit_cost DECIMAL(12,2) NULL    COMMENT '单位成本（可能为空）',
  ref_no    VARCHAR(30)  NULL     COMMENT '来源单号',
  PRIMARY KEY (txn_id),
  KEY idx_txn_mat_date (mat_id, txn_date),
  KEY idx_txn_date (txn_date)
) ENGINE=InnoDB COMMENT='库存流水';

-- 12. 工单（MES）
CREATE TABLE work_order (
  wo_id       INT          NOT NULL COMMENT '工单ID',
  wo_no       VARCHAR(30)  NOT NULL COMMENT '工单号',
  mat_id      INT          NOT NULL COMMENT '产出物料',
  line_name   VARCHAR(20)  NOT NULL COMMENT '产线',
  plan_qty    INT          NOT NULL COMMENT '计划数量',
  actual_qty  INT          NOT NULL DEFAULT 0 COMMENT '已完工数量',
  start_date  DATE         NOT NULL COMMENT '计划开工',
  due_date    DATE         NOT NULL COMMENT '计划完工',
  finish_date DATE         NULL     COMMENT '实际完工日期',
  status      VARCHAR(10)  NOT NULL COMMENT '未开工/进行中/已完工/已关闭',
  PRIMARY KEY (wo_id),
  UNIQUE KEY uk_wo_no (wo_no),
  KEY idx_wo_mat (mat_id)
) ENGINE=InnoDB COMMENT='生产工单';

-- 13. 报工记录
CREATE TABLE production_report (
  rpt_id      INT          NOT NULL COMMENT '报工ID',
  wo_id       INT          NOT NULL COMMENT '工单ID',
  report_date DATE         NOT NULL COMMENT '报工日期',
  emp_id      INT          NOT NULL COMMENT '报工人',
  good_qty    INT          NOT NULL COMMENT '良品数',
  scrap_qty   INT          NOT NULL COMMENT '报废数',
  work_hours  DECIMAL(6,2) NOT NULL COMMENT '工时',
  PRIMARY KEY (rpt_id),
  KEY idx_rpt_wo (wo_id),
  KEY idx_rpt_date (report_date)
) ENGINE=InnoDB COMMENT='生产报工';

-- 14. 质量检验
CREATE TABLE quality_inspect (
  qi_id         INT         NOT NULL COMMENT '检验ID',
  wo_id         INT         NOT NULL COMMENT '工单ID',
  inspect_date  DATE        NOT NULL COMMENT '检验日期',
  inspect_type  VARCHAR(10) NOT NULL COMMENT '首检/巡检/终检',
  sample_qty    INT         NOT NULL COMMENT '抽检数',
  defect_qty    INT         NOT NULL COMMENT '不良数',
  defect_code   VARCHAR(20) NULL     COMMENT '缺陷代码（无不良为 NULL）',
  PRIMARY KEY (qi_id),
  KEY idx_qi_wo (wo_id)
) ENGINE=InnoDB COMMENT='质量检验';

-- 15. 应收发票
CREATE TABLE ar_invoice (
  ar_id           INT          NOT NULL COMMENT '发票ID',
  ar_no           VARCHAR(30)  NOT NULL COMMENT '发票号',
  cust_id         INT          NOT NULL COMMENT '客户ID',
  so_id           INT          NULL     COMMENT '关联销售订单（可空）',
  invoice_date    DATE         NOT NULL COMMENT '开票日期',
  due_date        DATE         NOT NULL COMMENT '到期日',
  amount          DECIMAL(14,2) NOT NULL COMMENT '发票金额',
  received_amount DECIMAL(14,2) NOT NULL DEFAULT 0 COMMENT '已收金额',
  status          VARCHAR(10)  NOT NULL COMMENT '未收/部分收款/已收',
  PRIMARY KEY (ar_id),
  UNIQUE KEY uk_ar_no (ar_no),
  KEY idx_ar_cust (cust_id)
) ENGINE=InnoDB COMMENT='应收发票';

-- 16. 应付发票
CREATE TABLE ap_invoice (
  ap_id       INT          NOT NULL COMMENT '发票ID',
  ap_no       VARCHAR(30)  NOT NULL COMMENT '发票号',
  sup_id      INT          NOT NULL COMMENT '供应商ID',
  invoice_date DATE        NOT NULL COMMENT '开票日期',
  due_date    DATE         NOT NULL COMMENT '到期日',
  amount      DECIMAL(14,2) NOT NULL COMMENT '发票金额',
  paid_amount DECIMAL(14,2) NOT NULL DEFAULT 0 COMMENT '已付金额',
  status      VARCHAR(10)  NOT NULL COMMENT '未付/部分付款/已付',
  PRIMARY KEY (ap_id),
  UNIQUE KEY uk_ap_no (ap_no),
  KEY idx_ap_sup (sup_id)
) ENGINE=InnoDB COMMENT='应付发票';

-- 17. 会计科目
CREATE TABLE chart_of_account (
  account_code VARCHAR(10) NOT NULL COMMENT '科目编码',
  account_name VARCHAR(50) NOT NULL COMMENT '科目名称',
  acc_type     VARCHAR(10) NOT NULL COMMENT '资产/负债/权益/成本/损益',
  direction    VARCHAR(4)  NOT NULL COMMENT '借/贷（余额方向）',
  PRIMARY KEY (account_code)
) ENGINE=InnoDB COMMENT='会计科目';

-- 18. 凭证头
CREATE TABLE gl_voucher (
  voucher_id   INT         NOT NULL COMMENT '凭证ID',
  voucher_no   VARCHAR(30) NOT NULL COMMENT '凭证号',
  voucher_date DATE        NOT NULL COMMENT '凭证日期',
  period       CHAR(7)     NOT NULL COMMENT '会计期间 yyyy-MM',
  voucher_type VARCHAR(4)  NOT NULL COMMENT '记/收/付/转',
  summary      VARCHAR(100) NOT NULL COMMENT '摘要',
  status       VARCHAR(10) NOT NULL COMMENT '已审核/未审核',
  PRIMARY KEY (voucher_id),
  UNIQUE KEY uk_voucher_no (voucher_no),
  KEY idx_v_period (period)
) ENGINE=InnoDB COMMENT='凭证头';

-- 19. 凭证明细
CREATE TABLE gl_entry (
  entry_id     INT          NOT NULL COMMENT '分录ID',
  voucher_id   INT          NOT NULL COMMENT '凭证ID',
  account_code VARCHAR(10)  NOT NULL COMMENT '科目编码',
  dept_id      INT          NULL     COMMENT '部门（辅助核算）',
  debit        DECIMAL(14,2) NOT NULL DEFAULT 0 COMMENT '借方',
  credit       DECIMAL(14,2) NOT NULL DEFAULT 0 COMMENT '贷方',
  PRIMARY KEY (entry_id),
  KEY idx_entry_voucher (voucher_id),
  KEY idx_entry_account (account_code)
) ENGINE=InnoDB COMMENT='凭证明细';
