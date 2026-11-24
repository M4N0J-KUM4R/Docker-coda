## Situation

"After we moved the database into Docker, it got slow." The db team blames Docker. Docker's docs say volumes are fast. Your manager wants numbers, not opinions: is the container slow, or is it WHERE the data lives?

## Your Task

1. Measure write speed inside the container's own file system.
2. Measure writes to a bind mount and to a named volume — the two places data can live.
3. Move the data to the fastest layer and prove the database got its speed back.

## What You Already Know

From S6.5.1 — The Database Was Slow, Then Everything Died. Reconstruct the Cascade. — you already know:

- `docker logs --timestamps s651-db | tail -5`
- `docker logs s651-api1 | grep -c "IMMEDIATELY" || echo "api1: retries without waiting"`
- `docker rm -f s651-db`


## How Experts Think

"Is it Docker?" is not a question. "Which storage layer, how many MB/s?" is. Measure each layer, one at a time.
