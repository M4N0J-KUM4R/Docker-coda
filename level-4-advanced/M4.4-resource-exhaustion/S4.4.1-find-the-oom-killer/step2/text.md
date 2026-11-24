## Step 2 — Read the Kernel's Verdict

Has the OOM killer already struck? Check the *state* fields:

```bash
docker inspect tenant-leak --format 'OOMKilled={{.State.OOMKilled}} ExitCode={{.State.ExitCode}} Status={{.State.Status}}'
```

```{{exec}}
```

The strong version of this evidence lives in the kernel log:

```bash
dmesg 2>/dev/null | grep -i "killed process" | tail -3 || echo "no OOM events yet"
```

```{{exec}}
```

`Killed process` lines are the kernel's confession: who it shot and why (out of memory). In real incidents this grep is often your first command — it tells you containers were *already* dying before users noticed.

### Hint

{{hint:OOMKilled=true + ExitCode=137 = 'the kernel killed it'. 137 = 128+9 (SIGKILL). Memorize 137 — it appears on every incident channel sooner or later.}}
