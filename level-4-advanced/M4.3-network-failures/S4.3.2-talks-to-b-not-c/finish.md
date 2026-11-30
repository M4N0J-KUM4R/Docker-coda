## What Actually Happened

1. The asymmetry was real: A+B shared net-x, C sat alone on net-y.
2. The network map (one loop command) showed the design at a glance and ended the guessing.
3. The fix was a _design decision_ — connect A to net-y if they should talk, or refuse and document
   if they shouldn't.

## Why This Matters

Half of network "bugs" are undeclared design. The map-first habit (list memberships before touching
anything) replaces arguments with evidence, and the compose-file habit makes the design _visible in
review_ instead of tribal knowledge.

## Break It

"Fix" it wrong: `docker network connect net-x ct-c` instead of connecting _A_ to net-y. Now C is on
both walls — reachable, and able to reach the frontend. The map shows the hole you just made.
Undisciplined connects accumulate into invisible topology.

## Think About This

- Why doesn't the default bridge save you here? (No DNS name book on it — even co-located containers
  can't find each other by name.)
- How would you make the _intended_ topology testable? (A CI job that runs the map loop and diffs it
  against a declared expected map.)

## Challenge

Build a three-wall lab: public / api / private, with A on all three, B on public+api, C on
api+private. Write the expected map first, run the loop, diff. Now your team has an executable
topology test.

## Success Criteria

- You map networks before touching anything.
- You treat every connect as a design decision with an owner.

## Next up

S4.4.1 — Something is eating all the memory. Find it before the kernel does.
