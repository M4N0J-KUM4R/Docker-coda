## Step 4 — Close the Incident

Log the finding and clean up:

1. Report: "app-data volume pre-created by root; app runs as uid 1000; fixed by chown at volume init + Dockerfile fix; no 777."
2. Remove the lab volume: `docker volume rm s421-data`.

```{{exec}}
```

**The rule to remember:** permissions are data — they live *in* the volume and travel with it. Fix them at creation time, and every future container inherits a clean room.
