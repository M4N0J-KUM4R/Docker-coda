## Situation

A deploy script gone wrong wrote garbage over your database volume. The app won't start. Data may still be in there — but every wrong move now can destroy it for real. This is the scenario where calm procedure beats cleverness.

## Your Task

Triage a damaged volume: stop the damage, inspect without touching, rescue what survives, and rebuild clean.

## What You Already Know

From S4.4.2 — CPU Starvation: Everything Is Slow — you already know:

- `docker stats --no-stream --format 'table {{.Name}}	{{.CPUPerc}}	{{.MemUsage}}' | sort -k2 -rh | head -5`
- `docker stop hog`
- `docker start hog`


