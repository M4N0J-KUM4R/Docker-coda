Reproduce the incident on your terms, in a small, safe way: give a container a tiny memory limit and let it try to use more.

```bash
docker rm -f s612-victim 2>/dev/null
docker run -d --name s612-victim --memory 32m busybox:latest \
  sh -c 'dd if=/dev/zero of=/dev/null bs=64M'
sleep 5
docker ps -a --filter name=s612-victim
```

The container is gone and the exit code is 137. Reproduced.

```{{exec}}
```

### Hint

{{hint:dd writes 64 MB into memory while the container may only use 32 MB. The kernel steps in.}}
