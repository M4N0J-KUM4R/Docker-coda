## What Actually Happened

The db's data sat on a slow storage layer (in real life: usually a bind mount into a synced or
networked folder). The container was never the problem — the location of the bytes was. Named
volumes put the data on the fast path, managed by Docker, surviving restarts.

## Why This Matters

"Is X slow?" arguments end careers and start flame wars; "layer A gives 800 MB/s, layer B gives 90"
ends meetings. Measure layers separately, then place data deliberately.

## Break It

Point the db at a bind mount under a synced folder (on laptops: the shared VM folder) and rerun dd.
The number collapses — congratulations, you have now felt exactly what "we moved to Docker and it
got slow" really was.

## Think About This

Where does YOUR database's data live right now — bind mount, named volume, or container layer
(deleted on rebuild!)? Answer with `docker inspect`, not with memory.
