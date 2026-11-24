Build the leaking image and pull the password out of it. This is exactly what an attacker would do:

```bash
cd /tmp/s541-app && docker build -t s541-leaky .
docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' s541-leaky | grep DB_
```

There it is. The password rides inside the image config. Anyone who can pull the image can read it — no hacking needed. And you cannot remove it from the layers; it is there in every built image, forever.

```{{exec}}
```

### Hint

{{hint:ENV lines live in the image metadata. Metadata travels with the image everywhere it goes.}}
