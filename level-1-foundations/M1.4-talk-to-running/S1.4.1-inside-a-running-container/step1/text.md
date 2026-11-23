## Step 1 — Look at It From the Outside

A container called `websrv` is running (setup started it). Check on it:

```bash
docker ps
```

```{{exec}}
```

From the outside you only see: name, image, status. That is like standing outside a house reading the mailbox. To see the rooms, you must go in.

### Hint

{{hint:The PORTS column may say the app listens on port 80 *inside*. Ports come in the next module — ignore them for now.}}
