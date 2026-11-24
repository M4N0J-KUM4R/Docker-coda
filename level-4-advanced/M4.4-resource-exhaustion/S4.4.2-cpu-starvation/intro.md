## Situation

New ticket: "the site is slow — like, *all* the time." Nothing is down, memory is fine, but every request crawls. On a shared server, someone is eating the CPU, and everyone else starves.

## Your Task

Find the CPU hog, prove the causal chain with numbers, and fix it with fair-share limits.

## What You Already Know

From S4.4.1 — Find the OOM Killer's Victim — you already know:

- `docker stats --no-stream --format 'table {{.Name}}	{{.MemUsage}}	{{.MemPerc}}' | sort -k3 -rh | head -5`
- `docker inspect tenant-leak --format '{{.HostConfig.Memory}}'`
- `docker inspect tenant-leak --format 'OOMKilled={{.State.OOMKilled}} ExitCode={{.State.ExitCode}} Status={{.State.Status}}'`


