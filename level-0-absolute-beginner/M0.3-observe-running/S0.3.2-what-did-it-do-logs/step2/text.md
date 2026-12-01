# Step 2 — Follow Logs in Real Time

Reading past logs is useful, but you often want to watch what's happening RIGHT NOW — like `tail -f`
on a regular log file.

## Try this

```bash
docker logs --follow logs-noisy
```{{exec}}

(The `--follow` flag is sometimes shortened to `-f`. Both work.)

## What you should see

The `logs-noisy` container is set up to print a numbered log line every 2 seconds. You'll see
something like:

```
log line 1 at 12:00:02
log line 2 at 12:00:04
log line 3 at 12:00:06
log line 4 at 12:00:08
log line 5 at 12:00:10
```

And it keeps going. The terminal is "stuck" — but in a useful way. Every time the container prints a
new line, you see it appear.

## The mental model

`docker logs` (without `--follow`) reads the transcript so far. `docker logs --follow` reads the
transcript AND keeps listening for new lines. It's like the difference between reading yesterday's
chat history and opening today's chat to see new messages arrive.

## Stop following

Press `Ctrl+C` to stop following. The container keeps running — you just stopped watching. (The
container is detached; it doesn't care whether you're watching.)

Verify the container is still running:

```bash
docker ps --filter "name=logs-noisy"
```{{exec}}

Status: `Up X minutes`. Good.

## When you've seen the live logs and pressed Ctrl+C

Click "Next".

---

## Hints

### Hint 1

The flag is `--follow` or `-f` for short.

### Hint 2

The command is: `docker logs --follow logs-noisy` (or `docker logs -f logs-noisy`)

### Hint 3

To stop following, press Ctrl+C. The container keeps running.

### Hint 4

Exact command: `docker logs -f logs-noisy`
