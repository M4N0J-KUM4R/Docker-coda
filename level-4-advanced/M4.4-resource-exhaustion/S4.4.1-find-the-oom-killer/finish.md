## What Actually Happened

1. `docker stats` ranked the eaters; `docker inspect` confirmed the leaker was uncaged (`Memory=0`).
2. Kernel evidence (OOMKilled / exit 137 / `dmesg`) is the authoritative verdict.
3. Containment (`--memory`) turned machine-level risk into container-local death; the app ticket
   cures it.

## Why This Matters

Memory exhaustion escalates silently — until the kernel starts shooting neighbours. The
find→read→contain→cure→prevent arc is reusable verbatim on any server, and the same fields surface
identically in compose and Kubernetes.

## Break It

Skip containment and just restart the leaker — memory refills within minutes and the page returns.
Restarting without limits treats the symptom; containment changes the _blast radius_ immediately.

## Think About This

- Why is 137 ambiguous? (128+9 = SIGKILL — but a _manual_ `kill -9` also yields 137. Check OOMKilled
  to separate execution from murder.)
- Your app _legitimately_ needs 2 GB — how do you choose the cage? (Measure real p99 usage, add
  headroom, alert at 80% of the cage.)

## Challenge

Write the "no uncaged containers" check as a 5-line script with a proper exit code and run it as a
cron job. You just automated prevention.

## Success Criteria

- You can identify a memory eater with two independent tools.
- You know 137/OOMKilled and where the kernel writes its verdicts.
- You contain before you cure — and never skip prevention.

## Next up

S4.4.2 — CPU starvation: everything is slow, nothing is down.
