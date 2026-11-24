Read the code with the evidence in your hand — you are looking for a coin flip:

```bash
cat /tmp/s641-app/server.sh
```

Found it: `$((RANDOM % 10)) -eq 0` — one line that fails one in ten requests ON PURPOSE (a "feature flag" someone half-built, never finished). Remove the coin flip and prove the fix:

```bash
docker rm -f s641-server
sed -i 's/if \[ $((RANDOM % 10)) -eq 0 \]; then/if false; then/' /tmp/s641-app/server.sh
cd /tmp/s641-app && docker build -q -t s641-server . >/dev/null
docker run -d --name s641-server -p 8080:8080 -v /tmp/s641-app:/tmp/s641-app s641-server
sleep 1
for i in $(seq 1 100); do curl -s -o /dev/null -w '%{http_code}\n' http://localhost:8080; done | sort | uniq -c
```

One hundred requests, one answer: 200. Case closed.

```{{exec}}
```

### Hint

{{hint:The proof of a fix is the same experiment that found the bug — same loop, new result.}}
