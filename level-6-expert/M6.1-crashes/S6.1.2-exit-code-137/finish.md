## What Actually Happened

The container used more memory than its limit. The kernel sent SIGKILL (128+9=137) and set
OOMKilled=true. Nobody "did" anything — the system worked as designed, on a container nobody had
sized.

## Why This Matters

Exit codes are a language. 137 = killed for memory. 1 = the app gave up. 0 = clean exit. Reading the
state (`OOMKilled`, `ExitCode`) instead of guessing turns a mystery into a one-line postmortem.

## Break It

Run two containers, each limited to 32m, each eating 64m, at the same time. Watch which one the
kernel picks. OOM killing picks victims — badly sized services die first.

## Think About This

Which of your containers has no memory limit? Each one is a way for one bad app to hurt the whole
host. Limits are not punishment — they are fire walls.
