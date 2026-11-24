#!/bin/bash
# setup.sh — S5.2.2 "Give Me Numbers, Not Stories"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

docker rm -f s522-app >/dev/null 2>&1 || true
rm -rf /tmp/s522-site /tmp/s522-snapshots.log
mkdir -p /tmp/s522-site
cat > /tmp/s522-site/metrics <<'EOF'
# HELP orders_total Orders created since start
# TYPE orders_total counter
orders_total 10
EOF

echo "Lab ready. A metrics file is waiting at /tmp/s522-site/metrics. Step 1 serves it."
exit 0
