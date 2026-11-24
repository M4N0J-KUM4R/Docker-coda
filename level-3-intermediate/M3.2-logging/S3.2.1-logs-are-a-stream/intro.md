## Situation

Your app crashed last night. You ran `docker logs app` and found… nothing. The app "logged fine" — into a file inside the container. The container was recreated. The evidence is gone.

## Your Task

Learn the one rule of container logging — write to the console, never to a file — and see what happens on both sides of the rule.
