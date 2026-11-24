#!/bin/bash
# setup.sh — Scenario S3.7.1 "Multi-Stage: Small Final Image"
# Idempotent. Provides the Go source the learner will package.

set -e

if ! docker info >/dev/null 2>&1; then
  echo "FAIL: docker daemon is not running." >&2
  exit 1
fi

mkdir -p /tmp/s371
cat > /tmp/s371/main.go <<'EOF'
package main

import (
	"fmt"
	"net/http"
)

func main() {
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintln(w, "hello from a 10MB server")
	})
	http.ListenAndServe(":8080", nil)
}
EOF
# No Dockerfile yet — writing it is the learner's job.
rm -f /tmp/s371/Dockerfile

docker rm -f tiny-go 2>/dev/null || true

exit 0
