## What Actually Happened

A typo in a config key slept in a file for days. When the container was restarted (a deploy, a host
reboot — anything), the check ran and the app refused to start. Three "random" crashes in an hour,
one character of cause.

## Why This Matters

Exit codes, logs and timestamps turn "it's broken" into "this file, this line". That skill — not
knowing Docker trivia — is what incident response is.

## Break It

Rename another key in the config (`PAYMENTS_MODE` → `PAYMENTS_MDOE`) and restart. Different log
line, same method. The method does not care what the bug is.

## Think About This

Why did nobody see this for days? Because nothing tested the config until production ran it. A CI
check (run the app once after every commit) would have caught this before any user did.
