## Step 3 — Prove the File Is Gone

Start the same image again and look for your file:

```bash
docker run --rm alpine:3.19 cat /tmp/important.txt
```{{exec}}

You get: `No such file or directory`. Your file is gone — even though the _image_ is still right
there.

This is the lesson:

> Changes inside a container are throwaway. Only what is saved **outside** the container survives.
> (Saving data properly = volumes — that is S1.5.)

### Hint

> **Hint:** If the command prints an error and the container exits with a failure code — that is
> exactly what we want to see here.
