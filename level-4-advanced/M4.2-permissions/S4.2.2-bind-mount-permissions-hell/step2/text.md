## Step 2 — Escape 1: Make the uids Agree

The cleanest escape: line up the numbers. Match the container's uid to the folder owner:

```bash
docker run --rm -v /tmp/s422-share:/work --user 1001 alpine:3.19 sh -c 'echo from-container > /work/app.txt'
ls -ln /tmp/s422-share/app.txt
```

```{{exec}}
```

It wrote, and the host file belongs to 1001 — your "teammate". Same uid = no translation = no pain.

In a real dev setup you make this automatic: build the dev image with `ARG UID` and set `--build-arg UID=$(id -u)` so the image's user *is* you. Document the uid like the API it is.

### Hint

{{hint:Some teams create a shared group (e.g. GID 2000), chgrp the project folder to it, and add every image user to that group — group permissions instead of matching uids.}}
