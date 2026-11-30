## Situation

Your team runs two kinds of programs in Docker. A web server that must always come back when it
dies. And a worker that should stop quietly when the job is done. Last week someone put the wrong
restart policy on both. The web server stayed down for an hour. The worker restarted itself all
night and made a mess.

## Your Task

1. Run a web server with `--restart always` and kill it. Watch Docker bring it back.
2. Run a failing worker with `--restart on-failure` and watch it retry.
3. Run a job that exits with code 0 and see that `on-failure` leaves it alone.
