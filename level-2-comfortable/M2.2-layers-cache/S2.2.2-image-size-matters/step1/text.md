## Step 1 — Weigh the Images

Build the provided image and compare sizes:

```bash
cd /tmp/s222
docker build -t fat:1.0 .
docker images
```

```{{exec}}
```

`fat:1.0` is much bigger than `alpine:3.19` (about 5 MB). Why?

**Two reasons, simply:**

1. **Base choice** — `debian` carries hundreds of files alpine does not.
2. **Leftovers** — `apt-get install` downloaded package lists and installer files, and they stay baked in the image. Your app needed the *installed programs*, not the download junk.

### Hint

{{hint:docker images sorts by nothing useful — pipe to sort -k7 -h to compare the SIZE column nicely.}}
