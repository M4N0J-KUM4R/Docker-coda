Run the two "apps". Each one prints a line every 2 seconds to stdout. That is the key: logs to stdout go straight to Docker.

```bash
docker run -d --name s521-app1 busybox:latest sh -c 'while true; do echo "app1: order created"; sleep 2; done'
docker run -d --name s521-app2 busybox:latest sh -c 'while true; do echo "app2: payment ok"; sleep 2; done'
```

Check that both are running:

```bash
docker ps --filter name=s521-
```

Read one app's logs with `docker logs s521-app1`. That works, but you have to look at each container one by one. With 20 containers that is 20 terminal windows.

```{{exec}}
```

### Hint

{{hint:A good app logs to stdout, not to a file inside the container. Files inside the container die with the container. docker logs works because the app writes to stdout.}}
