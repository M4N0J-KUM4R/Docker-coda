## Situation

The server is gasping: memory at 99%, random containers dying. Somebody's app leaks — but which? And is anything actually broken yet? The kernel's OOM killer will pick victims *soon*; you want to pick the culprit *first*.

## Your Task

Use `docker stats`, `docker inspect` and kernel evidence to find the memory eater, then cage it and prove the fix.

## What You Already Know

From S4.3.2 — Container A Can Talk to B but Not to C — Why? — you already know:

- `docker exec ct-a ping -c1 -W2 ct-b; echo "A->B: $?"`
- `docker network inspect net-x --format 'net-x: {{range .Containers}}{{.Name}} {{end}}'`
- `docker network inspect $n --format '{{.Name}}: {{range .Containers}}{{.Name}} {{end}}'`


