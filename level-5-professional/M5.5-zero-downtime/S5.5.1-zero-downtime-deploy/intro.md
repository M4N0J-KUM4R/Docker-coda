## Situation

Your team runs a small web app in one container. Every deploy works like this: stop the old container, start the new one. Users pay for that gap — during every deploy the site is down for seconds. Today a customer complained: "your site was down again, right when I was paying."

## Your Task

1. See the gap: break the service on purpose by restarting the container.
2. Run the new version next to the old one, before stopping the old one.
3. Put a tiny proxy in front and switch traffic without any failed requests.

## What You Already Know

From S5.4.1 — Stop Putting Passwords in the Dockerfile — you already know:

- `docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' s541-leaky | grep DB_`
- `docker run --name s541-app --env-file /tmp/s541-app/app.env s541-leaky`
- `docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' s541-clean | grep DB_ || echo "no DB secrets in the image"`


## The Big Idea

Old way: stop old, start new — a gap in the middle.
New way: start new first, check it works, then move traffic, then stop old. The gap never happens.
