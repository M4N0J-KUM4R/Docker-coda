Build the image. Write a Dockerfile (start FROM busybox or a small nginx — you choose, you defend). One working example:

```bash
cat > /tmp/s711-app/Dockerfile <<'INNEREOF'
FROM busybox:latest
COPY site/ /site/
COPY start.sh /start.sh
CMD ["sh", "/start.sh"]
INNEREOF
cd /tmp/s711-app && docker build -t s711-web:v1 .
```

The tag is v1 — not latest. You already know why (Level 5, rollback).

```{{exec}}
```

### Hint

{{hint:Check the image exists with docker image inspect s711-web:v1 before moving on.}}
