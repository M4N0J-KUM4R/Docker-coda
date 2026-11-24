One more case. A job that finishes with success (exit code 0). It should NOT be restarted. Run it:

```bash
docker run --name s512-job --restart on-failure busybox:latest sh -c 'echo job done; exit 0'
```

Then check it:

```bash
docker inspect -f 'exit={{.State.ExitCode}} restarts={{.RestartCount}}' s512-job
```

Exit code 0, restart count 0. `on-failure` only restarts failures. A finished job stays finished.

That is the rule of thumb: web servers get `always`, workers get `on-failure` (with a cap), one-shot jobs get `no`.

```{{exec}}
```

### Hint

{{hint:Exit code 0 means success. on-failure sees success and does nothing.}}
