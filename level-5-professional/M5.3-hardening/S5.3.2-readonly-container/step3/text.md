Most apps need to write somewhere: a temp folder, a cache. Give the app a small writable place with a tmpfs — memory-backed, wiped when the container stops:

```bash
docker rm -f s532-ro
docker run -d --name s532-ro --read-only \
  --tmpfs /tmp:size=16m \
  busybox:latest sleep infinity
```

Now test both sides. Writing to /etc must fail:

```bash
docker exec s532-ro sh -c 'echo x > /etc/nope' || echo "good: refused"
```

Writing to /tmp must work:

```bash
docker exec s532-ro sh -c 'echo app-data > /tmp/cache && cat /tmp/cache'
```

That is the professional shape: locked file system, one small writable door.

```{{exec}}
```

### Hint

{{hint:tmpfs lives in memory, not on disk. It disappears when the container stops — perfect for temp files, wrong for data you want to keep.}}
