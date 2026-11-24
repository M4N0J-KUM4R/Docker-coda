## Step 1 — Compare "Friday" With "Today"

The deploy pulled `shop-api:latest` again and the behaviour changed. First law of incidents: **compare what changed**. Fingerprints of what you are running:

```bash
docker image inspect shop-api:latest --format '{{.Id}}'
docker image inspect alpine:3.19 --format '{{.Id}}'
```

```{{exec}}
```

In this lab both are alpine:3.19 — the "registry" has not moved *yet*. Now simulate Monday: the publisher moves the tag (here: a teammate re-tags `shop-api:latest` onto a different base — the classic real-world drift):

```bash
docker tag busybox:latest shop-api:latest 2>/dev/null || docker pull -q busybox:latest && docker tag busybox:latest shop-api:latest
docker image inspect shop-api:latest --format '{{.Id}}'
```

```{{exec}}
```

Different fingerprint, same tag, same deploy command. **The tag moved; nobody told you.** That is the whole mystery of "nothing changed".

### Hint

{{hint:ID is the fingerprint of the files. Same tag + different ID = the drift, caught red-handed.}}
