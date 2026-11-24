The fix is not "add memory until it stops dying". It is: give the container an honest limit and make the app fit inside it.

```bash
docker rm -f s612-victim
docker run -d --name s612-victim --memory 128m --restart unless-stopped busybox:latest \
  sh -c 'dd if=/dev/zero of=/dev/null bs=8M'
sleep 4
docker inspect -f 'running={{.State.Running}} oom={{.State.OOMKilled}}' s612-victim
```

The workload (8 MB) now fits inside the limit (128 MB), and if it ever grows past the limit again, Docker restarts it instead of the host falling over.

```{{exec}}
```

### Hint

{{hint:An honest limit turns "the host dies at 3am" into "one container restarts". That is the professional trade.}}
