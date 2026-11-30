## Situation

Your team runs a small web app in one container. Every deploy works like this: stop the old
container, start the new one. Users pay for that gap — during every deploy the site is down for
seconds. Today a customer complained: "your site was down again, right when I was paying."

## Your Task

1. See the gap: break the service on purpose by restarting the container.
2. Run the new version next to the old one, before stopping the old one.
3. Put a tiny proxy in front and switch traffic without any failed requests.

## The Big Idea

Old way: stop old, start new — a gap in the middle. New way: start new first, check it works, then
move traffic, then stop old. The gap never happens.
