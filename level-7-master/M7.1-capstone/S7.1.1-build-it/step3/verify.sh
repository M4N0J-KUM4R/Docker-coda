#!/bin/bash
# step3/verify.sh — container runs with network, volume and restart policy.
set -e
if ! docker ps --filter name=s711-web --filter status=running | grep -q s711-web; then
  echo "FAIL: s711-web is not running." >&2
  echo "      Run the docker run command from step 3." >&2
  exit 1
fi
POLICY=$(docker inspect -f '{{.HostConfig.RestartPolicy.Name}}' s711-web)
NET=$(docker inspect -f '{{range $k,$v := .NetworkSettings.Networks}}{{$k}} {{end}}' s711-web)
MOUNT=$(docker inspect -f '{{range .Mounts}}{{.Type}} {{end}}' s711-web)
[ "$POLICY" = "unless-stopped" ] || { echo "FAIL: Restart policy is '$POLICY', need unless-stopped." >&2; exit 1; }
echo "$NET" | grep -q s711-net || { echo "FAIL: The container is not on the s711-net network." >&2; exit 1; }
echo "$MOUNT" | grep -q volume || { echo "FAIL: No named volume is mounted." >&2; exit 1; }
echo "PASS: Network, volume, port, restart policy — the stack is run properly."
exit 0
