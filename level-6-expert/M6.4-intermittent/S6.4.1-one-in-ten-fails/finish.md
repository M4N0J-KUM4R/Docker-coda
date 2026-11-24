## What Actually Happened

Half a feature (a random failure switch) shipped to production and slept there. Nothing in time or load correlated — because the "cause" was a dice roll in the code.

## Why This Matters

"Sometimes it fails" erodes user trust faster than "it is down" — at least downtime is honest. Volume + counting + logs + code-reading kills intermittent bugs; guessing at networks and ghosts does not.

## Break It

Rebuild with `% 2` instead of `% 10` and rerun your loop. Half the requests fail — see how obvious the same bug becomes when the rate is higher. Intermittent bugs are just rare-rate bugs.

## Think About This

Your load test averaged responses and saw nothing. What else in your tooling hides failures inside averages — dashboards, alert thresholds, weekly reports?
