## Step 2 — Read Each Change and Judge It

Look at what was actually done, like an auditor:

```bash
docker exec hotfix-web cat /usr/share/nginx/html/index.html
docker exec hotfix-web cat /root/hotfix.txt
```

```{{exec}}
```

Two findings:

1. The page was edited **in place** — works now, gone at the next redeploy.
2. A note file proves someone knew this was informal.

Now copy the changes out to safety (the container's layer is throwaway; your file system is not):

```bash
docker cp hotfix-web:/usr/share/nginx/html/index.html /tmp/hotfix-index.html
docker cp hotfix-web:/root/hotfix.txt /tmp/hotfix-note.txt
cat /tmp/hotfix-index.html
```

```{{exec}}
```

### Hint

{{hint:docker cp works both ways: host→container and container→host. It is how you pull evidence out of a dying container.}}
