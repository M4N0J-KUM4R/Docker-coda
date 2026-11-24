## Situation

Every morning someone runs `docker-compose up` for the staging stack. About one time in five, the web container dies instantly; rerunning it fixes it. The team calls it "the staging ghost" and shrugs. Ghosts are just bugs with bad reputations.

## Your Task

1. Recreate the flaky start and watch it fail.
2. Read the compose file and the app's logs to find the startup race.
3. Fix the order problem properly and run the stack three times without a failure.

## What You Already Know

From S6.4.1 — One in Ten Requests Fails. Reproduce It Locally. — you already know:

- `docker rm -f s641-server`
- `curl -s -o /dev/null -w '%{http_code}
' http://localhost:8080`


## How Experts Think

"The second run always works" is not a mystery — it is timing. Something started before something else was ready. Find the something.
