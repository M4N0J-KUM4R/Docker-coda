Watch the climb. Two samples, a minute apart, tell you more than a month of guessing:

```bash
docker stats --no-stream --format '{{.Name}} mem={{.MemUsage}}' s631-worker
sleep 60
docker stats --no-stream --format '{{.Name}} mem={{.MemUsage}}' s631-worker
```

The number grew — that is the leak, happening in front of you. In production this same shape appears over hours; here it is compressed.

```{{exec}}
```

### Hint

{{hint:One sample is a fact about one second. Two samples with time between them are a trend.}}
