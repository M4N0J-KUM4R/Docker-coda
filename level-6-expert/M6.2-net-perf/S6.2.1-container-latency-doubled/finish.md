## What Actually Happened

A batch job without CPU limits landed on the shared host and slowed every other container's work,
including their network handling. "The network got slow" was really "the CPU got busy".

## Why This Matters

Containers share the host. Without limits, one workload's appetite becomes everyone's latency.
Limits are how you make one team's batch job safe to run next to another team's API.

## Break It

Set `--cpus 0.05` on the neighbour. Too strict — the batch job now takes forever, and someone files
"our job hangs". Limits need the workload's real needs, not guesses.

## Think About This

Which of your containers run without `--cpus` or `--memory`? Every one of them is a neighbour that
can go noisy. Name them now; cap them this sprint.
