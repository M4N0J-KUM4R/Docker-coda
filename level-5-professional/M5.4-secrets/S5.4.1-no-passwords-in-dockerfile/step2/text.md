Now run the app the good way: the password comes from a file at run time, not from the image.

```bash
docker run --name s541-app --env-file /tmp/s541-app/app.env s541-leaky
```

The app reads the new password from its environment, but the image itself still has no password inside it. The env file stays on your machine. It never goes into git and never goes into a registry.

```{{exec}}
```

### Hint

{{hint:--env-file reads key=value lines from a file and gives them to this one container only.}}
