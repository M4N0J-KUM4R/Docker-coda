## Step 2 — Remove the Container

Now delete the container:

```bash
docker rm -f writer
```

```{{exec}}
```

And check it is really gone:

```bash
docker ps -a
```

```{{exec}}
```

No `writer` in the list. The container — and **everything written inside it** — is gone.

Where did `/tmp/important.txt` go? It lived on a thin writable layer *on top of* the image. That layer belonged to that one container. Container removed → layer thrown away.

The image itself never changed. Run it again and you get a clean, fresh container.

### Hint

{{hint:Think of it like a whiteboard: the image is the printed sheet under it. Erase the whiteboard and your writing is gone — the print is untouched.}}
