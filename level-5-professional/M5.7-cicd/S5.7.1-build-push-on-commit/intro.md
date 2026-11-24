## Situation

Your team deploys by hand: someone builds an image on their laptop and pushes it. Once, the wrong image went out because the person built from an old folder. You want a script that anyone can run after any commit, and it always does the same thing: build, tag, push.

## Your Task

1. Build the app image and start a private registry (a small server that stores images).
2. Tag and push the image to that registry, then pull it back.
3. Turn the steps into one repeatable build-push script and run it twice to see the cache work.

## The Big Idea

CI/CD means: a commit goes in, the same steps run every time — build, tag, push — with no human memory involved.
