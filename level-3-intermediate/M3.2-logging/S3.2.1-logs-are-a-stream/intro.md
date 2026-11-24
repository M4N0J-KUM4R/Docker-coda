## Situation

Your app crashed last night. You ran `docker logs app` and found… nothing. The app "logged fine" — into a file inside the container. The container was recreated. The evidence is gone.

## Your Task

Learn the one rule of container logging — write to the console, never to a file — and see what happens on both sides of the rule.

## What You Already Know

From S3.1.2 — What Did the Container Change? — you already know:

- `docker diff hotfix-web`
- `docker exec hotfix-web cat /usr/share/nginx/html/index.html`
- `docker cp hotfix-web:/usr/share/nginx/html/index.html /tmp/hotfix-index.html`


