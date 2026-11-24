Correlate: which requests failed, and WHEN? The server logs every answer with a timestamp:

```bash
tail -30 /tmp/s641-app/server.log
grep -c 500 /tmp/s641-app/server.log
grep -c 200 /tmp/s641-app/server.log
```

500s appear scattered between 200s — no pattern in time, no pattern in load. That shape says: the failure lives in the request path itself, not in traffic spikes or memory. It is code, not luck.

```{{exec}}
```

### Hint

{{hint:"Random in time, steady in rate" is the signature of a cause inside the code — a coin flip someone wrote by accident.}}
