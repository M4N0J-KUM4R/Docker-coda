## What Actually Happened

1. Docker collects **stdout/stderr only**. Logging to a file inside the container traps the evidence
   in the throwaway layer.
2. The fix is a habit: apps log to the console; `docker logs` (and log shippers) do the rest.
3. Unbounded json-file logs can fill disks; `--log-opt max-size/max-file` caps and rotates them.

## Why This Matters

"Twelve-factor logs" — treat logs as event streams to stdout — is the contract between your app and
every modern platform. Break it and you lose incidents' evidence; follow it and centralized logging
comes free, forever.

## Break It

`docker rm -f logs-bad` while its log file still exists… the log is gone with the container. Then
imagine that file held the only record of yesterday's breach.

## Think About This

- Your framework logs to `/var/log/app.log` by default and you cannot change it — what is the
  classic trick? (Symlink or tee the file to /dev/stdout at startup.)
- Where do _multi-container_ compose logs go? (docker-compose logs -f aggregates every service's
  stream — try it.)

## Challenge

Run `docker-compose logs` on the Level 2 capstone stack and find one line from each service,
interleaved with correct timestamps. Then cap a compose service's logs with
`logging: driver: json-file, options: max-size: 10m` in the file.

## Success Criteria

- You can state the logging contract in one sentence.
- You can cap log growth on any container.

## Next up

S3.3.1 — One container ate all the memory and took the machine down.
