## Step 2 — See That Two Tags Can Point at the Same Files

Compare the fingerprints:

```bash
docker images
```

```{{exec}}
```

If `alpine:latest` and `alpine:3.19` show the **same IMAGE ID**, they are the *same files* with two name tags. Today the publisher pointed `latest` at 3.19. Next month they will point it at 3.20 — same tag name, different IMAGE ID, different software.

That is the drift. The tag did not change. The files behind it did.

You can also prove it directly:

```bash
docker image inspect alpine:latest --format '{{.Id}}'
docker image inspect alpine:3.19   --format '{{.Id}}'
```

```{{exec}}
```

### Hint

{{hint:IMAGE ID is the fingerprint of the files. Same ID = same files, no matter what the tags say.}}
