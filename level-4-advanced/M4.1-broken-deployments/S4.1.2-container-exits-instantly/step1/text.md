## Step 1 — Evidence Trick 1: The Corpse Still Speaks

A container that exits is *stopped*, not deleted. Its logs and exit code survive:

```bash
docker run --name crasher crash-a
docker ps -a --filter name=crasher --format '{{.Status}}'
docker logs crasher
docker inspect crasher --format 'exit code: {{.State.ExitCode}}'
```

```{{exec}}
```

Read the evidence like a detective: logs say `cat: /nonexistent-config: No such file` and exit code `1` — the app crashed on a missing file. (`docker ps -a` is your morgue: stopped containers wait there with their last words.)

### Hint

{{hint:Exit codes: 1 = app error, 125 = docker itself failed, 126 = command not runnable, 127 = command not found. The code narrows the hunt before you read a line.}}
