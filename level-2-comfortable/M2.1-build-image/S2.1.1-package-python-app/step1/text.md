## Step 1 — The Recipe Is Called a Dockerfile

An image is built from a recipe file named `Dockerfile` (no ending, capital D). Go to the app folder and create one:

```bash
cd /tmp/s211-app
```{{exec}}

One click writes the file and prints it back, so you can check it. To change a line, open the **Editor** tab at the top of the page.

Create a file named `Dockerfile` with exactly these lines:

```bash
cat > /tmp/s211-app/Dockerfile <<'EOF'
FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
CMD ["python", "app.py"]
EOF
cat /tmp/s211-app/Dockerfile
```{{exec}}

**Read it in simple words, line by line:**

- `FROM` — start from a ready image that already has Python
- `WORKDIR /app` — make /app the working folder inside the image
- `COPY requirements.txt .` — copy the dependency list in
- `RUN pip install` — install the dependencies (while building)
- `COPY . .` — copy the rest of the app in
- `CMD` — the command to run when a container starts

### Hint

> **Hint:** The file must be named exactly "Dockerfile" — capital D, no .txt ending.
