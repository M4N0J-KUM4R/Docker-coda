## What Actually Happened

You turned one vague sentence into a running system with seven defensible decisions — and you proved
each one by breaking the system and watching the right layer absorb the hit.

## Why This Matters

Every level you finished was one brick: images, layers, ports, volumes, networks, health checks,
limits, secrets, deploys, rollback, diagnosis. This capstone asked for the house. The next person
who joins your team inherits your DECISIONS.md instead of yourguesses.

## Break It

Delete the volume (`docker volume rm s711-data` after removing the container) and think: what did
you just lose? Every dependency of your stack is something that can be deleted by accident — know
which ones are backed up.

## Think About This — What Comes Next

- Orchestration: Kubernetes runs this same design across many machines.
- Compose in production: the whole stack as one reviewed file.
- Real CI/CD: your build-push script behind a git push. You did not just learn Docker. You learned
  to make systems that survive contact with reality.
