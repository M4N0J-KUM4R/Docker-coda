## Step 3 — Fix: Fair Share, Not Banishment

The hog may be a *legitimate* batch job — the sin was taking everything, not using CPU. Give it a fair share:

```bash
docker rm -f hog
docker run -d --name hog --cpus 0.25 alpine:3.19 sh -c 'while :; do :; done' >/dev/null
```

```{{exec}}
```

Now measure the new world:

```bash
docker stats --no-stream --format 'table {{.Name}}\t{{.CPUPerc}}' | sort -k2 -rh | head -4
time docker exec site-api sh -c 'echo x > /dev/null'
```

```{{exec}}
```

The hog still works — capped at a quarter core. The victims breathe again. **CPU limits are how neighbours share a machine; `--cpus 0.25` means "25% of one core, no matter how hungry you are."**

### Hint

{{hint:For batch jobs, low priority without a hard cap can be even better: --cpu-shares (relative weight) lets them use idle CPU but yield instantly.}}
