## Situation

Last sprint someone deployed a broken build. The proxy switched traffic to it and users got errors
for two minutes. The build "worked" — the process was running. It just did not work. The fix is a
gate: traffic may only move to a new container after a health check says it is good.

## Your Task

1. Learn what a health check is and run a container that has one.
2. See a broken build fail the check — and get marked unhealthy.
3. Deploy with a gate: only declare "safe to switch" when the new container reports healthy.

## The Big Idea

A health check is the container answering "are you really working?" every few seconds. Traffic only
goes to containers that answer yes.
