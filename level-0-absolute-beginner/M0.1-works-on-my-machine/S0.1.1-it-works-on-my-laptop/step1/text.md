# Step 1 — Try to Run Ravi's App on This Machine

Ravi said the script works on his laptop. You don't know what Python version is on this machine. Neither does Ravi. Let's find out the hard way.

The script `app.py` is already in your working directory (the setup script put it there). Let's try to run it directly with whatever Python is on this machine.

This machine is the old server. It is running an **older Python** than Ravi's laptop — older than 3.10 — so the `match` statement in `app.py` is not even valid syntax here. That is the whole problem in one word.

## Try this

```bash
python3 app.py
```{{exec}}
```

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

<details>
<summary><b>Hint 1</b></summary>
<p>The file <code>app.py</code> is already in your current directory. Just run <code>python3 app.py</code>.</p>
</details>

<details>
<summary><b>Hint 2</b></summary>
<p>If you got <code>command not found</code>, that's the point. Don't fix it by installing Python. Read on.</p>
</details>

<details>
<summary><b>Hint 3</b></summary>
<p>If you got a syntax error, the error message itself tells you the Python version is too old to understand <code>match</code>.</p>
</details>

<details>
<summary><b>Hint 4</b></summary>
<p>The exact command is <code>python3 app.py</code>. If it fails, that's the lesson — click Next to see how Docker solves this.</p>
</details>
