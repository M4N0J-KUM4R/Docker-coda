## Situation

A teammate's compose stack refuses to come up. The errors pile up: "port already allocated", "service X is unhealthy", "no such image". Three small config bugs, one frustrated teammate — and a good excuse to master `docker-compose config` as the debugger's first stop.

## Your Task

Fix a compose file that fails three different ways, learning where each error class is hiding.

## What You Already Know

From S4.5.2 — Backup Before Destroy — you already know:

- `docker volume ls --format '{{.Name}}	{{.Driver}}'`
- `docker volume inspect s452-orders --format '{{json .Labels}}'`
- `docker run --rm -v s452-orders:/data:ro -v /tmp/s452-backups:/backup alpine:3.19 \`


