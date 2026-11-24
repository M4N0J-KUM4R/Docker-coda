Now the switch. A tiny nginx proxy sits in front and sends traffic to the containers. While it points at v1, you change its config to point at v2 and reload it — a reload takes milliseconds and drops nothing.

```bash
docker run -d --name s551-proxy --network s551-net -p 8080:80 \
  -v /tmp/s551-html/nginx-proxy.conf:/etc/nginx/nginx.conf:ro nginx:alpine
curl -s localhost:8080   # Version 1

sed -i 's/s551-v1:80/s551-v2:80/' /tmp/s551-html/nginx-proxy.conf
docker exec s551-proxy nginx -s reload
curl -s localhost:8080   # Version 2 — no request was lost
```

The reload moves traffic without a single dropped request. After that, stop the old v1 whenever you like.

```{{exec}}
```

### Hint

{{hint:Real platforms (load balancers, Kubernetes Services) do exactly this: run the new, check it, then switch traffic.}}
