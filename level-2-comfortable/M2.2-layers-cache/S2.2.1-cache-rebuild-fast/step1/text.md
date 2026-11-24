## Step 1 — Build Twice, Watch the Second One

Build the provided image twice:

```bash
cd /tmp/s221
docker build -t slow:1.0 .
docker build -t slow:1.0 .
```

```{{exec}}
```

The second build finished almost instantly, right? Look at its output — lines say `CACHED`. Docker builds your recipe as **layers** (one per instruction) and remembers each finished layer. If nothing that a step depends on changed, Docker reuses the stored layer instead of doing the work again.

### Hint

{{hint:Layers are like save-points in a game. If the level from save-point 3 onward is unchanged, you resume from save-point 3.}}
