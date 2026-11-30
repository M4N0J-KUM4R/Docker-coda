## Step 2 — One Command Up, One Command Down

Start everything:

```bash
cd /tmp/s241
docker-compose up -d
```{{exec}}

Watch them appear:

```bash
docker-compose ps
```{{exec}}

Two containers running, named after the project folder (`s241_web_1`, `s241_cache_1`). Try the web
one:

```bash
curl -s http://localhost:8080
```{{exec}}

nginx answers. Now the magic command:

```bash
docker-compose down
```{{exec}}

Everything stopped and removed, network cleaned up. `up` builds the whole stage; `down` strikes it.
(Compose has a name for each "up" group — the _project_, by default the folder name.)

### Hint

> **Hint:** -d means detached (background), like before. Add docker-compose logs web when something
> misbehaves.
