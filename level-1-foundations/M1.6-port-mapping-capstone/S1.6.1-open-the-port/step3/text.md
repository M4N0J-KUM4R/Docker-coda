## Step 3 — Your Own Page, Your Own Port (Capstone)

Now put all of Level 1 together: a custom page (bind mount), a named container, a chosen port, and a settings check.

Serve your own page instead of nginx's default:

```bash
docker rm -f site
docker run -d --name site -p 8080:80 -v /tmp/s161-html:/usr/share/nginx/html:ro nginx:alpine
```

```{{exec}}
```

(That `-v /tmp/s161-html:/usr/share/nginx/html:ro` glues your folder over the site folder — `ro` means read-only.)

Ask the container for its settings, like a debugger would:

```bash
docker exec site env | head -3
curl -s http://localhost:8080
```

```{{exec}}
```

Your own words: **Level 1 complete!** Images, containers, names, config, exec, volumes, ports — all in one command. This is a real (if tiny) deployment.

Clean up when you like: `docker rm -f site`.

### Hint

{{hint:If the page did not change, check the mount path: nginx serves from /usr/share/nginx/html.}}
