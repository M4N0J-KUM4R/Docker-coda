## Step 3 — Run It

Run a container from your image, with a port door like in Level 1:

```bash
docker run -d --name myapp -p 5000:5000 myapp:1.0
```

```{{exec}}
```

Check the app answers:

```bash
curl -s http://localhost:5000
```

```{{exec}}
```

`Hello from my own image!` — your app, packed, running from your image.

Now the payoff. Send the image to your teammate:

```bash
docker save myapp:1.0 -o myapp.tar
```

```{{exec}}
```

One file. They run `docker load -i myapp.tar` and then the same `docker run` — no Python install, no pip, no "works on my machine". (Or push it to a registry, as you learned in Level 1.)

Clean up: `docker rm -f myapp`.

### Hint

{{hint:Flask inside the container listens on 0.0.0.0:5000 — that is why app.py says host="0.0.0.0". Otherwise the port door would lead to a wall.}}
