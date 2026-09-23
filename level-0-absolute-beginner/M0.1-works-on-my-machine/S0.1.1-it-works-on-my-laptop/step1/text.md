# Step 1 — Try to Run Ravi's App on This Machine

Ravi said the script works on his laptop. You don't know what Python version is on this machine. Neither does Ravi. Let's find out the hard way.

## Try this

Run Ravi's script directly:

```bash
python3 assets/app.py
```

(If `python3` is not found, try `python`. If neither is found, that's actually a perfect example of the problem we're about to solve.)

## Observe what happens

You'll probably see one of three things:

1. **A syntax error mentioning `match` or `case`** — this means the Python on this machine is too old (3.9 or earlier). The `match` statement was added in Python 3.10.
2. **`python3: command not found`** — this machine doesn't even have Python installed.
3. **The script runs and prints "Ravi's App"** — congrats, this machine happens to have Python 3.10+. (You got lucky. Ravi didn't.)

Whichever one happened, the point is the same: **the script's behavior depends on what is installed on the machine it runs on.**

That is the core problem. Ravi's laptop has Python 3.11. The server has Python 3.6 (or no Python at all). Same script, different results.

## When you've tried it

Click "Next" to see what just happened — and then we'll fix it with Docker.

---

## Hints

You probably don't need hints for this step — just try the command and observe. But if you're stuck:

### Hint 1
Make sure you are in the scenario's root directory. The path `assets/app.py` is relative.

### Hint 2
If you got `command not found`, that's the point. Don't fix it by installing Python. Read on.

### Hint 3
If you got a syntax error, the error message itself tells you the Python version is too old to understand `match`.

### Hint 4
The exact command is `python3 assets/app.py`. If it fails, that's the lesson.
