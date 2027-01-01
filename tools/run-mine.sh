#!/usr/bin/env bash
# 批量执行「我的解答」里已经写好的 SQL，并把结果导出成表格
# 用法： ./run-mine.sh              跑全部（只跑写了 SELECT 的）
#        ./run-mine.sh L4           只跑某一档（L1~L5）
# 可用环境变量覆盖连接：MYSQL_HOST / MYSQL_PORT / MYSQL_USER / MYSQL_PASSWORD / MYSQL_DB

set -u
cd "$(dirname "$0")/.."

HOST="${MYSQL_HOST:-127.0.0.1}"
PORT="${MYSQL_PORT:-3306}"
USER_="${MYSQL_USER:-erp}"
PASS="${MYSQL_PASSWORD:-erp123456}"
DB="${MYSQL_DB:-erp}"
FILTER="${1:-}"
OUT="out/results"
mkdir -p "$OUT"

# 选客户端：本机有 mysql 就用本机，否则进容器执行
if command -v mysql >/dev/null 2>&1; then
  run_sql() { mysql -h"$HOST" -P"$PORT" -u"$USER_" -p"$PASS" "$DB" \
                --batch --default-character-set=utf8mb4 < "$1"; }
elif command -v docker >/dev/null 2>&1; then
  run_sql() { docker exec -i erp-sql-practice mysql -uroot -p"${MYSQL_ROOT_PASSWORD:-root123456}" "$DB" \
                --batch --default-character-set=utf8mb4 < "$1"; }
else
  echo "找不到 mysql 客户端，也没有 docker。先装 mysql-client，或在 docker 目录启动容器。"
  exit 1
fi

ok=0
skip=0
bad=0
for dir in questions/01/*/; do
  [ -d "$dir" ] || continue
  f="${dir}solution.sql"
  [ -f "$f" ] || continue
  id=$(basename "${dir%/}")
  case "$id" in
    *"$FILTER"*) ;;
    *) continue ;;
  esac
  # 没写 SQL 的（只有注释/空行）直接跳过
  if ! grep -qiE '^[[:space:]]*(select|with)[[:space:]]' "$f"; then
    printf '  --   %-6s 还没写，跳过\n' "$id"
    skip=$((skip + 1))
    continue
  fi
  dst="$OUT/$id.tsv"
  if run_sql "$f" > "$dst" 2>"$OUT/$id.err"; then
    n=$(( $(wc -l < "$dst") - 1 ))
    [ "$n" -lt 0 ] && n=0
    printf '  OK   %-6s %s 行   -> %s\n' "$id" "$n" "$dst"
    rm -f "$OUT/$id.err"
    ok=$((ok + 1))
  else
    rm -f "$dst"
    printf '  FAIL %-6s 执行报错，见 %s\n' "$id" "$OUT/$id.err"
    grep -v "Using a password" "$OUT/$id.err" | head -3 | sed 's/^/         /'
    bad=$((bad + 1))
  fi
done

# 顺手把 tsv 转成带 BOM 的 csv（Excel 双击不乱码），没有 python3 就跳过
if command -v python3 >/dev/null 2>&1; then
  python3 - "$OUT" <<'PY'
import csv, glob, os, sys
d = sys.argv[1]
n = 0
for f in glob.glob(os.path.join(d, "*.tsv")):
    with open(f, encoding="utf-8") as src, \
         open(f[:-4] + ".csv", "w", encoding="utf-8-sig", newline="") as dst:
        w = csv.writer(dst)
        for line in src:
            w.writerow(line.rstrip("\n").split("\t"))
    n += 1
print("  已同时导出 %d 个 csv（UTF-8 BOM，Excel 可直接打开）" % n)
PY
fi

echo "----------------------------------------"
echo "已跑：$ok 题    未写：$skip 题    报错：$bad 题"
echo "结果目录：$OUT"
if [ "$bad" -gt 0 ]; then
  echo "报错多半是：表名/字段名写错、GROUP BY 少了列、窗口函数写进了 WHERE。"
  exit 1
fi
echo "跑完记得对一下各题目目录 README.md 的自查锚点。"
