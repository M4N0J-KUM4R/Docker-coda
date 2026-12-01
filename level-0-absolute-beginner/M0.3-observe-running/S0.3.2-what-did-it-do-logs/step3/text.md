# Step 3 — Limit and Tail the Logs

Real containers produce huge logs — megabytes of output. You usually don't want all of it. You want
the last 50 lines, or the last 5 minutes, or just the timestamps.

## Tail the last N lines

```bash
docker logs --tail 5 logs-noisy
```{{exec}}

Shows only the last 5 lines. `--tail 0` shows nothing (sometimes useful). `--tail 100` shows the
last 100.

## Show timestamps

```bash
docker logs --timestamps logs-noisy
```{{exec}}

(Or `--timestamps` + `-t` for short.) Prefixes each line with the timestamp Docker received it:

```
2025-01-01T12:00:02.123456789Z log line 1 at 12:00:02
2025-01-01T12:00:04.123456789Z log line 2 at 12:00:04
```

## Show logs since a time

```bash
docker logs --since 1m logs-noisy
```{{exec}}

Shows only logs from the last 1 minute. You can also use `--since 2h`, `--since 30s`, or
`--since 2025-01-01T12:00:00`.

## Combine flags

You can combine `--tail`, `--timestamps`, `--follow`:

```bash
docker logs --tail 10 --follow --timestamps logs-noisy
```{{exec}}

This shows the last 10 lines with timestamps, then keeps following for new lines.

## A real-world example

You deploy a web app. Users start complaining it's broken. You SSH into the server and run:

```bash
docker logs --tail 50 --follow my-web-app
```{{exec}}

This shows you the last 50 log lines from the app, then keeps streaming new ones as they come in.
You're watching the app's behavior in real time.

If you see errors in the last 50 lines, you know what went wrong. If not, you wait for new errors to
appear.

## When you've tried the flags

Click "Next" to wrap up.

---

## Hints

### Hint 1

`--tail N` shows the last N lines. `--timestamps` adds timestamps. `--since Xm` shows logs from the
last X minutes.

### Hint 2

You can combine flags: `docker logs --tail 10 --follow logs-noisy`.

### Hint 3

`--since` accepts human durations (`1m`, `2h`, `30s`) or RFC3339 timestamps (`2025-01-01T12:00:00`).

### Hint 4

Try this combination:

```
docker logs --tail 5 --timestamps logs-noisy
```
