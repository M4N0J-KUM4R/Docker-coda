Now turn it into a script — this is your "CI pipeline" in embryo. Save it as /tmp/s571-app/deploy.sh:

```bash
cat > /tmp/s571-app/deploy.sh <<'INNEREOF'
#!/bin/bash
set -e
cd "$(dirname "$0")"
VERSION=$(git rev-parse --short HEAD 2>/dev/null || date +%s)
docker build -t s571-app:$VERSION -t s571-app:latest .
docker tag s571-app:$VERSION localhost:5000/s571-app:$VERSION
docker push localhost:5000/s571-app:$VERSION
echo "pushed localhost:5000/s571-app:$VERSION"
INNEREOF
chmod +x /tmp/s571-app/deploy.sh
/tmp/s571-app/deploy.sh
/tmp/s571-app/deploy.sh
```

Run it twice. The second run is fast — Docker sees nothing changed and reuses the cached layers. That speed is what lets teams deploy many times a day.

```{{exec}}
```

### Hint

{{hint:On a real team, this script is not run by hand — a CI server (GitHub Actions, GitLab CI) runs it after every push. Same script, same steps.}}
