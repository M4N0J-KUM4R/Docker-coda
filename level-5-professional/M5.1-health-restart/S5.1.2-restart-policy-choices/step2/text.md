Now the worker. This one fails on purpose (exit code 1). Run it with `--restart on-failure`:

```bash
docker run -d --name s512-worker --restart on-failure busybox:latest sh -c 'echo doing work; exit 1'
```

Wait a few seconds, then count the retries:

```bash
docker inspect -f '{{.RestartCount}}' s512-worker
```

Run it a second time and you will see the number go up. Docker keeps trying because the exit code says "failure".

Careful: with `on-failure` and no limit, a truly broken worker retries forever. In real life add a cap: `--restart on-failure:5`.

```{{exec}}
```

### Hint

{{hint:The worker exits with code 1, so on-failure counts it as a failure and restarts it. Watch the RestartCount grow each time you check.}}
