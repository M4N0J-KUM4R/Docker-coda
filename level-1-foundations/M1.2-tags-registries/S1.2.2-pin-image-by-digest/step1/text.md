## Step 1 — Where Images Live: Registries

When you write `docker pull alpine:3.19`, Docker goes to the big public registry: **Docker Hub** (`docker.io`). Short names are expanded for you: `alpine:3.19` really means `docker.io/library/alpine:3.19`.

Other registries show a web-address-like first part:

- `ghcr.io/owner/image:tag` — GitHub's registry
- `registry.mycompany.com/team/app:1.4` — a private company registry

Search the public registry from the command line:

```bash
docker search alpine
```

```{{exec}}
```

`OFFICIAL [OK]` means the original makers of the software maintain that image.

### Hint

{{hint:If the first part of an image name looks like a web address, that part is the registry. No address = Docker Hub.}}
