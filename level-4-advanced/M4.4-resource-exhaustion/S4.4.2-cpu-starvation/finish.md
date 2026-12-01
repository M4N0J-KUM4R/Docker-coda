## What Actually Happened

1. One uncaged container monopolized a core; every neighbour queued behind it.
2. A control test (stop the hog → fast; start → slow) proved causation with numbers.
3. `--cpus 0.25` gave the hog a fair share — its work continues, the starvation ends.

## Why This Matters

CPU starvation has no error message and no crash — just a slow, vague "the site feels bad". The
measure→control→cap arc is how you turn a feeling into a fact and a fix, on any shared machine.

## Break It

Cap the hog with `--cpus 0.25` but leave a _victim_ uncapped and compute-heavy — they now steal from
each other; fairness needs _everyone_ caged, not just the known sinner.

## Think About This

- Why not just kill the hog? (It may be a legitimate nightly job — the goal is sharing, not
  eviction. `--cpu-shares` gives priority without waste.)
- What is the CPU analogue of OOMKilled? (Nothing — CPU is compressible; you get slower, not dead.
  That is why the symptom is latency, not outages.)

## Challenge

Create one batch container with `--cpu-shares 512` and one latency-critical container with
`--cpus 1.0`. Load the batch to the max and time the latency container's responses. Tune until both
meet their needs — you are now doing capacity engineering.

## Success Criteria

- You can find a CPU hog and prove causation with a control test.
- You can apply fair-share limits and prevent recurrence.

## Next up

S4.5.1 — The database volume is corrupted. Everything you know about volumes applies — under
pressure.
