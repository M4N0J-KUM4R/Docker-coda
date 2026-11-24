## Step 2 — Break the Cache by Touching Code

You changed one line of `app.py`. Rebuild:

```bash
echo "app version 2" > app.py
docker build -t slow:1.1 .
```

```{{exec}}
```

Everything rebuilt — including the slow "install dependencies" layer. Why?

**The cache rule, simply:** if one layer changes, every layer *after* it is rebuilt too. Your `COPY . /app` copies *everything*, so any code change makes that layer new — and the dependency install after it loses its cache every single time.

### Hint

{{hint:It is like an queue: once one person cuts in line, everyone behind them must shuffle forward again.}}
