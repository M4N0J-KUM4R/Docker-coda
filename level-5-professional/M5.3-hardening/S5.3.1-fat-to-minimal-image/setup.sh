#!/bin/bash
# setup.sh — S5.3.1 "Same App, Smaller Image"
set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: Docker is not running. Start Docker, then run setup again." >&2
  exit 1
fi

rm -rf /tmp/s531-app
mkdir -p /tmp/s531-app
cat > /tmp/s531-app/app.py <<'EOF'
print("hello from a small image")
EOF
cat > /tmp/s531-app/Dockerfile <<'EOF'
# The old way: a fat base and junk nobody needs.
FROM python:3.12
RUN apt-get update && apt-get install -y vim curl wget
COPY app.py /app/app.py
CMD ["python", "/app/app.py"]
EOF

echo "Lab ready. The old fat Dockerfile is at /tmp/s531-app/Dockerfile. Step 1 builds it."
exit 0
