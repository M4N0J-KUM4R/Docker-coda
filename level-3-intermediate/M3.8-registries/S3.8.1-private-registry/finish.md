## What Actually Happened

1. A registry is just a container serving the `/v2` image protocol — you ran one on port 5000.
2. Pushing = tagging with the registry address, then `docker push`; layers already known are
   skipped.
3. Pulling back proves the deploy story: any machine with network access to the warehouse can run
   your image.
4. Registry data lives in a volume — stop the warehouse, the images remain.

## Why This Matters

The push/pull loop is how software physically moves between machines. Running your own registry
demystifies every deploy system you will touch — CI pipelines, cloud registries, air-gapped installs
— they are all this loop with better dresses.

## Break It

Stop the registry (`docker stop registry`) and try the pull: connection refused. Infrastructure is
code too — but it can be down like anything else. Also try pushing to a _misspelled_ port and read
the error calmly.

## Think About This

- Why did production teams build private registries even when Docker Hub was free? (Control, speed
  on the local network, security scanning gates, air-gapped networks.)
- How would you make CI the _only_ thing allowed to push? (Registry authentication + CI-only
  credentials — the standard gate.)

## Challenge

Add a second tag (`:stable`) to the same image with `docker tag` and push it. List both tags from
the API. You have just run a release: same files, two names — exactly how `stable` pointers work in
real registries.

## Success Criteria

- You can run, feed, and read from your own registry.
- You can narrate build→tag→push→pull→run without notes.

## Next up

Level 4 — Advanced Engineer: real incidents. Broken deployments, permission puzzles, network
failures, resource exhaustion.
