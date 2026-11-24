The lab gave you a tiny fake app in `/tmp/s511/start.sh`. It touches a file called `/app-ready`, then sleeps. That ready file is how we know the app works.

Start the container (no health check yet):

```bash
docker run -d --name s511-app -v /tmp/s511/start.sh:/start.sh busybox:latest sh /start.sh
```

Now ask Docker how the app is:

```bash
docker ps --filter name=s511-app
```

It says "Up". But "Up" only means the process is alive. A frozen app is also "Up".

```{{exec}}
```

### Hint

Docker cannot see inside your app until you tell it how to check. That is the next step.

{{hint:Run the docker run command above, then run docker ps and look at the STATUS column. It will only say something like "Up 5 seconds".}}
