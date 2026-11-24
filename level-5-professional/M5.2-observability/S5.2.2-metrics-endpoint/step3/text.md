One read is a moment. A trend needs history. Scrape the page every 2 seconds and save each read with a timestamp:

```bash
for i in 1 2 3 4 5; do
  echo "$(date +%s) $(wget -qO- http://localhost:8080/metrics | grep '^orders_total')" \
    >> /tmp/s522-snapshots.log
  sleep 2
done
```

Look at the history:

```bash
cat /tmp/s522-snapshots.log
```

Five snapshots, one every 2 seconds. A monitoring system does exactly this — it just runs forever and stores it in a time-series database.

```{{exec}}
```

### Hint

{{hint:This loop is Prometheus in miniature: read the /metrics page, save it with a time, sleep, repeat.}}
