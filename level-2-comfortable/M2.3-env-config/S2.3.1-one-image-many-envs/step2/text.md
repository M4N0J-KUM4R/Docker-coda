## Step 2 — Override per Environment

Now run the *same image* three ways, dev / test / prod:

```bash
docker run --rm -e APP_MODE=production -e APP_GREETING="hello customer" env-app:1.0
docker run --rm -e APP_MODE=test -e APP_GREETING="hello robot" env-app:1.0
```

```{{exec}}
```

Same image, three behaviours. No rebuilds anywhere.

Where do the values *come from* in real life? Not from typing them into the run command on the server. Usually from a `.env` file next to a compose file, or from the orchestrator's secret store. Try the file way:

```bash
printf 'APP_MODE=staging\nAPP_GREETING=hello stage\n' > /tmp/s231/env.list
docker run --rm --env-file /tmp/s231/env.list env-app:1.0
```

```{{exec}}
```

`--env-file` reads many settings from one file. Remember this shape — compose uses it too.

### Hint

{{hint:-e wins over ENV, --env-file wins over nothing — later flags override earlier defaults, always.}}
