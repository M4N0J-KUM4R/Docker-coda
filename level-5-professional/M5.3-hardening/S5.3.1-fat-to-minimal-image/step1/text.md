Build the fat image and measure it:

```bash
cd /tmp/s531-app && docker build -t s531-fat .
docker images s531-fat
```

Look at the SIZE column. The `python:3.12` base carries a full Debian system. The `apt-get install` adds vim, curl and wget on top — none of them needed to run the app.

Ask the image what is inside:

```bash
docker run --rm s531-fat sh -c "python --version && which vim curl"
```

All that weight, just to print one line.

```{{exec}}
```

### Hint

{{hint:The build pulls a big base image the first time, so it can take a few minutes. Later builds reuse the layers.}}
