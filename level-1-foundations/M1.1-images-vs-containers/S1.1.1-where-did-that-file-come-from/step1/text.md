## Step 1 — Run a Command From "Nowhere"

This machine has no Alpine Linux installed. Check for yourself if you like — there is no `/bin/alpine` anything here.

Now run:

```bash
docker run alpine:3.19 ls /
```

```{{exec}}
```

You just ran the `ls` program **of Alpine Linux**, inside a tiny box of files called an *image*.

**In simple words:**

- An **image** = a packed snapshot of files (like a zip file that can run).
- A **container** = that snapshot, actually running, right now.

The `ls` you ran came from *inside the image*, not from this machine.

### Hint

{{hint:You do not need to install anything. The image already contains a full (very small) Linux file system: /bin, /etc, /usr and more.}}
