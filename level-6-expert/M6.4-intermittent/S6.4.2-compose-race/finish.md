## What Actually Happened

`depends_on` controls starting order, not readiness. Postgres started first but needed seconds to accept connections; web sometimes checked before that window closed. Restarting "fixed" it because the second run raced with a warm cache. The fix makes readiness explicit.

## Why This Matters

Every stack with more than one service has this bug waiting. It hides until a slow morning — a busy registry pull, a cold database — and then it looks like a ghost. Readiness checks kill it forever.

## Break It

Make db artificially slower (remove the healthcheck and add `sleep 15` to db's entrypoint via a command override). Even the fixed web now waits patiently — the gate holds. That is the difference between luck and design.

## Think About This

Where else does your team say "just rerun it"? Every rerun is a race you have not found yet. The logs of the FIRST failing run contain the truth — keep them.
