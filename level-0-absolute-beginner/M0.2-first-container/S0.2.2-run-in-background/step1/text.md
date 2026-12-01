# Step 1 — Run nginx the Obvious Way (and Get Stuck)

Let's run nginx — a popular web server. There's an official `nginx` image on Docker Hub. We'll use
the `nginx:alpine` variant because it's small.

## Try this

```bash
docker run --name my-nginx-foreground nginx:alpine
```{{exec}}

(Note the `--name` flag. It gives the container a name you can refer to later, instead of Docker
generating a random one like `dreamy_einstein`.)

## Observe what happens

You'll see nginx start up. You'll see logs like:

```
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
...
2025/01/01 12:00:00 [notice] 1#1: start worker processes
```

And then... nothing. The terminal just sits there. nginx is running. It's serving HTTP requests. But
it never exits, so `docker run` never returns you to your shell.

**This is not a bug. This is what `docker run` does by default.** It runs the container in the
foreground, attached to your terminal. As long as the container is running, your terminal is
occupied.

## Your terminal is stuck — what now?

Don't panic. Don't close the terminal window. Just open a **new terminal tab** and continue to
Step 2. We'll come back to the stuck terminal in a moment.

(If you can't open a new tab, you can press `Ctrl+C` in the stuck terminal — that will send a SIGINT
to nginx, which will stop the container and give you your shell back. But try the next step first if
you can, so you can see what's happening.)

## When you've seen the stuck terminal (or pressed Ctrl+C)

Click "Next" — but only after you've either opened a new tab OR pressed Ctrl+C.

---

## Hints

### Hint 1

The command is: `docker run --name my-nginx-foreground nginx:alpine`

### Hint 2

If your terminal is "stuck", that's the point. Don't kill it yet. Open a new terminal tab to
continue.

### Hint 3

If you really need your terminal back, press `Ctrl+C`. nginx will receive a SIGINT and shut down.

### Hint 4

Open a new terminal tab. In that new tab, run `docker ps` — you should see `my-nginx-foreground`
listed as "Up".
