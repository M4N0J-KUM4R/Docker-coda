## Situation

You just joined the platform team at a small company. Your teammate Ravi hands you a Python script and says, "This works on my laptop, but it crashes on the server. Fix it."

Ravi will send you the script in step 1 (you'll create it from a code block). It just prints a welcome message. It uses Python 3.10 syntax — the `match` statement, which doesn't exist in older Python versions.

## Your Mission

1. Try to run Ravi's script directly on this machine. Watch it fail.
2. Run the exact same script inside a Docker container. Watch it work.
3. Understand what just happened.

## What You Already Know

Nothing. This is your first scenario. You do not need to know Docker yet. You just need to be willing to try things and observe what happens.

## What You Need to Figure Out

Why did the same file produce two different results in two different places? What is Docker actually doing that makes the second run work?

You won't fully answer that question in this scenario. You'll just feel the problem Docker solves. The full answer comes over the next few scenarios.
