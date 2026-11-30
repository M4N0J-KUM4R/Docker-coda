## What Actually Happened

- `--restart always` brings a container back after any crash. Good for web servers.
- `--restart on-failure` restarts only when the exit code is not 0. Good for workers. Always cap it
  (`on-failure:5`) so a broken worker does not loop forever.
- A job that exits with code 0 is a success. No policy restarts it.

## Why This Matters

Restart policy is your first line of defence. The right policy turns a 3 a.m. crash into a
non-event. The wrong policy either leaves a server down or hides a broken worker in an endless retry
loop.

## Break It

Run the failing worker with `--restart no`. It dies once and stays dead. That was last week's
outage.

## Think About This

Why does `docker stop` never trigger a restart, even with `always`? Because a stop is a human saying
"shut it down". Docker respects that.

## Challenge

Combine the two skills from this module: run a web server with `--restart always` AND a health
check. Kill the app inside (not the container). The container says "Up" but "unhealthy". Now you
know why restart policies and health checks are best friends.

## Success Criteria

- You can pick a restart policy and explain why.
- You know `docker stop` never triggers a restart.
- You always cap `on-failure` retries.

## Next up

S5.2.1 — Centralize Logs From All Containers in a Stack.
