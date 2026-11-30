## What Actually Happened

1. The base image carries nearly all CVE risk; `alpine:3.13` meant years of missing fixes.
2. Scanners (scout/trivy/grype) automate the read; the manual proxy (check base + package ages)
   works anywhere.
3. The fix is a rebuild on a fresh, pinned base — then continuous scanning in CI with a "new
   critical" gate.

## Why This Matters

CVE management is now table stakes for shipping containers. The loop — pin, rebuild on schedule,
scan in CI, gate on _new_ findings — is exactly what professional pipelines do, and you can now run
every piece of it by hand before automating it.

## Break It

Pin the _old_ base by digest and "secure" it — you have made the staleness permanent. Pinning and
freshness are a pair: pin to make builds reproducible, _bump the pin deliberately_ to stay patched.
Either half alone is a trap.

## Think About This

- Your image has one CVE in a library you never call. Fix or accept? (That is exploitability
  analysis — reachability, exposure, compensating controls. Document the acceptance; silence is not
  a decision.)
- Who owns base freshness in a team of ten? (Nobody, until it is a scheduled job with an owner. Then
  everybody.)

## Challenge

Scan your Level 3 multi-stage image with scout or the manual proxy. Rebuild it on the newest base,
re-scan, and write a 3-line "security diff" for the PR. That habit — security visible in the PR — is
the real skill.

## Success Criteria

- You can scan (or manually proxy-scan) any image and read the result.
- You fix CVEs by rebuilding on fresh bases, never by hiding reports.
- You know the CI gate: fail on new critical findings.

## Next up

Level 5 — Professional: healthchecks and self-healing, CI image builds, secret handling, and
registry hygiene.
