# Step 1 — Try to Run Ravi's App on This Machine

Ravi said the script works on his laptop. You don't know what Python version is on this machine. Neither does Ravi. Let's find out the hard way.

The script `app.py` is already in your working directory (the setup script put it there). Let's try to run it directly with whatever Python is on this machine.

This machine is the old server. It is running an **older Python** than Ravi's laptop — older than 3.10 — so the `match` statement in `app.py` is not even valid syntax here. That is the whole problem in one word.

## Try this

```bash
python3 app.py
```{{exec}}

## Observe what happens

You'll probably see one of three things:

1. **A syntax error mentioning `match` or `case`** — this means the Python on this machine is too old (3.9 or earlier). The `match` statement was added in Python 3.10.
2. **`python3: command not found`** — this machine doesn't even have Python installed.
3. **The script runs and prints "Ravi's App"** — congrats, this machine happens to have Python 3.10+. (You got lucky. Ravi didn't.)

Whichever one happened, the point is the same: **the script's behavior depends on what is installed on the machine it runs on.**

That is the core problem. Ravi's laptop has Python 3.11. This server has an old one. Same script, different results.

## When you've seen the result

Click "Next" to see how Docker fixes this. There's no "Check" button on this step — the failure you just observed IS the lesson. Step 2 will verify the actual fix.

---

## Hints

### Hint 1
The file `app.py` is already in your current directory. Just run `python3 app.py`.

### Hint 2
If you got `command not found`, that's the point. Don't fix it by installing Python. Read on.

### Hint 3
If you got a syntax error, the error message itself tells you the Python version is too old to understand `match`.

### Hint 4
The exact command is `python3 app.py`. If it fails, that's the lesson — click Next to see how Docker solves this.
