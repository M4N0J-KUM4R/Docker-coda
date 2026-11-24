## Situation

Security asks: "Which CVEs ship inside your images?" You have no idea — and neither does anyone else. Old base images carry known holes with names (CVE-2023-…), and you have been deploying them blind.

## Your Task

Scan a deliberately outdated image, read the report, and fix it the *right* way — by rebuilding on a fresh base, not by hiding the report.

## What You Already Know

From S4.6.1 — The Stack Won't Come Up — you already know:

- `docker-compose config 2>&1 | head -20`
- `docker-compose up -d 2>&1 | tail -6`
- `docker-compose config | grep image`


