Serve the metrics file with a tiny web server. busybox httpd is perfect for this:

```bash
docker run -d --name s522-app -p 8080:8080 \
  -v /tmp/s522-site:/site:ro \
  busybox:latest httpd -f -p 8080 -h /site
```

Now read the metrics page. From inside the container:

```bash
docker exec s522-app wget -qO- http://localhost:8080/metrics
```

And from your own machine through the published port:

```bash
wget -qO- http://localhost:8080/metrics
```

Both show the same page. Your app just became readable by machines.

```{{exec}}
```

### Hint

{{hint:httpd -f stays in the foreground so the container keeps running. -h sets the folder it serves.}}
