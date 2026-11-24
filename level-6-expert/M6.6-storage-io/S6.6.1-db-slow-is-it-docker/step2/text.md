Layer two: a bind mount (a host folder passed into the container — often through extra layers on some setups). Layer three: a named volume (Docker-managed disk). Same test, two places:

```bash
docker run --rm -v /tmp/s661-bind:/data busybox:latest \
  sh -c 'dd if=/dev/zero of=/data/t bs=1M count=50 2>&1 | tail -1'
docker run --rm -v s661-data:/data busybox:latest \
  sh -c 'dd if=/dev/zero of=/data/t bs=1M count=50 2>&1 | tail -1'
```

Compare all three numbers. On many machines the bind mount is slower (extra indirection), and the named volume is as fast as the container fs. Whichever is fastest on YOUR machine is where database data belongs.

```{{exec}}
```

### Hint

{{hint:Do not trust blog posts about bind mount speed — they describe other file systems. Trust your three numbers.}}
