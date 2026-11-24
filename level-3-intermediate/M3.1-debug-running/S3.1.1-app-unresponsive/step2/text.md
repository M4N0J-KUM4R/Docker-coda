## Step 2 — Second Check: Is the Process Really Alive?

Trust, but verify. Look *inside* the container at its process list:

```bash
docker top shop-api
```

```{{exec}}
```

One `sh` process, spinning at 100% CPU — busy, but doing nothing useful. A *healthy* app would show its real program (python, node, java…) possibly with workers. What you want to notice: **"running" in docker ps only means the main process exists** — a deadlocked process is also "running".

Two more quick probes for your toolkit:

```bash
docker stats --no-stream shop-api
docker exec shop-api ps aux
```

```{{exec}}
```

(If `ps` is missing in a tiny image, `docker top` from the host always works.)

### Hint

{{hint:100% CPU + no logs moving = classic busy-loop or deadlock signature.}}
