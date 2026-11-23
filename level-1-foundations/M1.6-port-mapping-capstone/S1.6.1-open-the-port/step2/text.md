## Step 2 — Open the Door with -p

Remove the locked one and start again with a port mapping:

```bash
docker rm -f weblocked
docker run -d --name site -p 8080:80 nginx:alpine
```

```{{exec}}
```

Read `-p 8080:80` in simple words: **machine-port : container-port**. "My port 8080 leads to the container's port 80."

Check that Docker built the door:

```bash
docker ps
```

```{{exec}}
```

The PORTS column now says `0.0.0.0:8080->80/tcp`. Reach through it:

```bash
curl -s http://localhost:8080
```

```{{exec}}
```

The nginx welcome page. You published your first website from a container.

### Hint

{{hint:Why 8080 and not 80? Port 80 on your machine may be taken (or need admin rights). Any free machine port works on the left side.}}
