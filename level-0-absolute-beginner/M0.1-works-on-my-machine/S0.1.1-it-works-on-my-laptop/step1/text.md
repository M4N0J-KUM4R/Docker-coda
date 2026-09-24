# Step 1 — Try to Run Ravi's App on This Machine

Ravi said the script works on his laptop. You don't know what Python version is on this machine. Neither does Ravi. Let's find out the hard way.

## Create Ravi's script

Ravi sent you his Python script. Click the block below to create the file `app.py` in your working directory. (The `{{exec}}` button runs all the commands in the block in your terminal.)

```bash
cat > app.py <<'PYEOF'
def handle_request(route):
    match route.split("/"):
        case [""]:
            return "Welcome to the home page."
        case ["users"]:
            return "Listing all users."
        case ["users", user_id]:
            return f"Showing user {user_id}."
        case _:
            return "404 Not Found."

if __name__ == "__main__":
    print("=== Ravi's App ===")
    print(handle_request(""))
    print(handle_request("users"))
    print(handle_request("users/42"))
    print(handle_request("unknown/path"))
PYEOF
```{{exec}}

Verify the file was created:

```bash
ls app.py && cat app.py
```{{exec}}

## Try to run it

```bash
python3 app.py
```{{exec}}

## Observe what happens

You'll probably see one of three things:

1. **A syntax error mentioning `match` or `case`** — this means the Python on this machine is too old (3.9 or earlier). The `match` statement was added in Python 3.10.
2. **`python3: command not found`** — this machine doesn't even have Python installed.
3. **The script runs and prints "Ravi's App"** — congrats, this machine happens to have Python 3.10+. (You got lucky. Ravi didn't.)

Whichever one happened, the point is the same: **the script's behavior depends on what is installed on the machine it runs on.**

That is the core problem. Ravi's laptop has Python 3.11. The server has Python 3.6 (or no Python at all). Same script, different results.

## Mark that you've observed the result

Once you've seen what happened (success or failure), create this marker file so the verification step knows you've tried:

```bash
touch /root/.step1-observed
```{{exec}}

## When you've done all the above

Click "Check" to verify, then click "Next" to see how Docker fixes this.

---

## Hints

### Hint 1
Just click each `{{exec}}` button in order. The first creates the file, the second runs it, the third creates the marker.

### Hint 2
If you got `command not found` for python3, that's the point. Don't fix it by installing Python. Read on.

### Hint 3
If you got a syntax error, the error message itself tells you the Python version is too old to understand `match`.

### Hint 4
The three commands to run (by clicking each `{{exec}}` block):
1. The heredoc that creates `app.py`
2. `python3 app.py`
3. `touch /root/.step1-observed`
