Prove a rebuilt image holds no secrets. Open the Dockerfile and delete the ENV line (the one with DB_PASSWORD). You can edit it with any editor, or run:

```bash
grep -v "DB_PASSWORD" /tmp/s541-app/Dockerfile > /tmp/s541-app/Dockerfile.clean
mv /tmp/s541-app/Dockerfile.clean /tmp/s541-app/Dockerfile
cd /tmp/s541-app && docker build -t s541-clean .
docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' s541-clean | grep DB_ || echo "no DB secrets in the image"
```

The image is clean. If you ever need to change the password, you change the env file and restart the container. The image never changes.

```{{exec}}
```

### Hint

{{hint:A clean inspect is the proof. If grep finds nothing, grep exits with an error — that is why the `|| echo` line is there.}}
