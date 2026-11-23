## Step 2 — Use the Setting Like an App Would

Apps read these variables in their code. This one-liner behaves like a tiny app:

```bash
docker run --rm -e NAME=Sam alpine:3.19 sh -c 'echo "Hello, $NAME!"'
```

```{{exec}}
```

Now the important experiment. Run the *same image* with a different value:

```bash
docker run --rm -e NAME=Dev alpine:3.19 sh -c 'echo "Hello, $NAME!"'
```

```{{exec}}
```

Same image. Different behaviour. **Nothing was rebuilt.**

That is why real apps read settings like `DATABASE_URL` or `MODE` from the environment: build *one* image, then choose dev/test/prod behaviour *when you run it*.

### Hint

{{hint:Inside sh -c '...', $NAME is read by the shell inside the container. That is where the variable lives.}}
