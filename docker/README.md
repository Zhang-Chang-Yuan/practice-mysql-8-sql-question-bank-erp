# 部署说明（Docker + MySQL 8）

全部题目基于 **MySQL 8.0**（用到窗口函数、CTE、`WITH ROLLUP`，5.7 跑不了 L4/L5）。下面三种方式任选一种，推荐 A。

---

## A. docker compose 启动（推荐）

```bash
# 1. 进入 docker 目录（就是本文件所在目录）
cd docker

# 2. 可选：改端口/密码
cp .env.example .env

# 3. 启动（首次会自动建库、建表、灌数据，约 20~40 秒）
docker compose up -d

# 4. 看日志，等到出现 "ready for connections"
docker compose logs -f mysql
```

容器里带了健康检查，用下面这条确认真的起来了（`STATUS` 显示 `healthy` 才算好）：

```bash
docker compose ps
```

连接（宿主机有 mysql 客户端时）：

```bash
mysql -h127.0.0.1 -P3306 -uerp -perp123456 erp
```

没有客户端就直接进容器：

```bash
docker exec -it erp-sql-practice mysql -uroot -proot123456 erp
```

验证数据是否灌好：

```sql
USE erp;
SHOW TABLES;                        -- 应为 19 张表
SELECT COUNT(*) FROM sales_order;   -- 应为 44
SELECT COUNT(*) FROM inventory_txn; -- 应为 240
```

> 想重来一遍：`docker compose down -v` 会连数据卷一起删掉，再 `up -d` 就是全新库。

---

## B. 不用 compose，一条 docker run

```bash
docker run -d --name erp-sql-practice \
  -e MYSQL_ROOT_PASSWORD=root123456 \
  -e MYSQL_DATABASE=erp \
  -e TZ=Asia/Shanghai \
  -p 3306:3306 \
  -v "$PWD/init:/docker-entrypoint-initdb.d:ro" \
  -v "$PWD/export:/var/lib/mysql-files" \
  mysql:8.0 \
  --character-set-server=utf8mb4 \
  --collation-server=utf8mb4_0900_ai_ci \
  --default-time-zone=+08:00 \
  --secure-file-priv=/var/lib/mysql-files
```

注意：这一步要在 `docker` 目录下执行（`init` 用相对路径挂载）。

---

## C. 已经装了本地 MySQL 8

```bash
mysql -uroot -p < init/01-schema.sql
mysql -uroot -p < init/02-data.sql
```

两个脚本自带 `DROP DATABASE IF EXISTS erp`，可以反复执行，每次都是干净的数据。

---

## 常见问题

**1. 中文变成 `???`**
建库用了 `utf8mb4`，但客户端连接字符集不对。JDBC 连接串加 `?characterEncoding=utf8`，或在会话里 `SET NAMES utf8mb4;`。Navicat / DBeaver 里把连接编码设为 UTF-8。

**2. `This version of MySQL doesn't yet support 'window functions'`**
你连的是 MySQL 5.7 或 MariaDB 10.x。L4、L5 必须 8.0+。

**3. `Expression #N of SELECT list is not in GROUP BY clause`**
MySQL 5.7 之后默认开启 `ONLY_FULL_GROUP_BY`。正确做法是把所有非聚合列写进 `GROUP BY`，不要为了省事关掉这个开关。

**4. `GROUP_CONCAT` 结果被截断**
默认上限 1024 字节：`SET SESSION group_concat_max_len = 100000;`

**5. 时间差 8 小时**
容器加了 `--default-time-zone=+08:00`；若你本地 MySQL 没配，`NOW()` 会是 UTC。

**6. 端口 3306 被占用**
改 `.env` 里的 `MYSQL_PORT=3307`，连接时用 3307。

**7. 初始化脚本没执行**
只有**数据目录为空**（首次启动）时 `docker-entrypoint-initdb.d` 才会执行。已经跑过就 `docker compose down -v` 再来。

---

## 数据会变吗

不会。数据是脚本确定性生成的（固定随机种子），所以每次重建后的行数、金额都一致——可以拿 各题目录 `questions/01/<题号>/README.md` 里的结果行数自查对错。
