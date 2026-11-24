## Situation

Your team runs two kinds of programs in Docker. A web server that must always come back when it dies. And a worker that should stop quietly when the job is done. Last week someone put the wrong restart policy on both. The web server stayed down for an hour. The worker restarted itself all night and made a mess.

## Your Task

1. Run a web server with `--restart always` and kill it. Watch Docker bring it back.
2. Run a failing worker with `--restart on-failure` and watch it retry.
3. Run a job that exits with code 0 and see that `on-failure` leaves it alone.

## What You Already Know

From S5.1.1 — The Process Is Running but the App Is Hung — Add a Health Check — you already know:

- `docker run -d --name s511-app -v /tmp/s511/start.sh:/start.sh busybox:latest sh /start.sh`
- `docker ps --filter name=s511-app`
- `docker rm -f s511-app`


