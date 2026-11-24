One request proves nothing. Fire a hundred and count:

```bash
for i in $(seq 1 100); do
  curl -s -o /dev/null -w '%{http_code}\n' http://localhost:8080
done | sort | uniq -c
```

Roughly 90 successes and 10 failures. The customer was right and the load test was blind — it averaged instead of counted. Failures that hide from averages show up in counts.

```{{exec}}
```

### Hint

{{hint:If you saw 100×200, run it again — "one in ten" is random. Repeat until the 500s appear.}}
