## Step 2 — One Command Up, One Command Down

Start everything:

```bash
cd /tmp/s241
docker compose up -d
```

```{{exec}}
```

Watch them appear:

```bash
docker compose ps
```

```{{exec}}
```

Two containers running, named after the project folder (`s241-web-1`, `s241-cache-1`). Try the web one:

```bash
curl -s http://localhost:8080
```

```{{exec}}
```

nginx answers. Now the magic command:

```bash
docker compose down
```

```{{exec}}
```

Everything stopped and removed, network cleaned up. `up` builds the whole stage; `down` strikes it. (Compose has a name for each "up" group — the *project*, by default the folder name.)

### Hint

{{hint:-d means detached (background), like before. Add docker compose logs web when something misbehaves.}}
