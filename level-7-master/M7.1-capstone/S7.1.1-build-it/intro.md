## Situation

The product team walks over with a wish and no spec: "We have a small web app. Deploy it. It should be reliable, secure, observable, and easy for developers to update. Budget: one small server."

That is the whole ticket. There is no checklist, no hints in the ticket, no "click here". You have finished Levels 0–6. Now you are the engineer: design it, build it, test it, break it, recover it, and explain every choice.

## Your Task

1. Write the plan BEFORE building (PLAN.md).
2. Build the image and run the stack properly (network, volume, restart policy).
3. Make it reliable and observed (health check, log limits).
4. Make it secure (read-only container, no secrets in env).
5. Break it on purpose and recover — prove the design holds.
6. Write DECISIONS.md: every choice and why.

## What You Already Know

From S6.6.1 — The Database Container Is Slow. Is It Docker's Fault? — you already know:

- `docker exec s661-db sh -c 'dd if=/dev/zero of=/testfile bs=1M count=50 2>&1 | tail -1'`
- `docker run --rm -v /tmp/s661-bind:/data busybox:latest \`
- `docker rm -f s661-db`


## The Big Idea

Senior engineering is not knowing more commands. It is making choices you can defend when someone asks "why?".
