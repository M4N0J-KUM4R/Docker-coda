## Step 3 — Turn the Hotfix Into a Real Fix

A hotfix inside a container is a loan; the real fix must live in the image. Edit the *source* (or here, the served folder) and rebuild the proper way:

```bash
sed "s/HOTFIXED/FIXED PROPERLY/" /tmp/hotfix-index.html > /tmp/s161-html/index.html 2>/dev/null || \
  mkdir -p /tmp/s161-html && sed "s/HOTFIXED/FIXED PROPERLY/" /tmp/hotfix-index.html > /tmp/s161-html/index.html
docker run -d --name fixed-web -p 18081:80 -v /tmp/s161-html:/usr/share/nginx/html:ro nginx:alpine
curl -s http://localhost:18081
```

```{{exec}}
```

Now the fix survives redeploys — it lives outside the container, in files that belong to the project.

Close out the incident:

```bash
docker rm -f hotfix-web fixed-web
```

```{{exec}}
```

**The rule:** `docker diff` → `docker cp` → proper fix → rebuild. Never leave production running on invisible edits.

### Hint

{{hint:In a real project, "the source" is the git repo and "rebuild" is docker build — same idea as this lab.}}
