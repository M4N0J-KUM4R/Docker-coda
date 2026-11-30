## Situation

"After we moved the database into Docker, it got slow." The db team blames Docker. Docker's docs say
volumes are fast. Your manager wants numbers, not opinions: is the container slow, or is it WHERE
the data lives?

## Your Task

1. Measure write speed inside the container's own file system.
2. Measure writes to a bind mount and to a named volume — the two places data can live.
3. Move the data to the fastest layer and prove the database got its speed back.

## How Experts Think

"Is it Docker?" is not a question. "Which storage layer, how many MB/s?" is. Measure each layer, one
at a time.
