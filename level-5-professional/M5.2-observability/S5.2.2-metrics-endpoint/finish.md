## What Actually Happened

- A `/metrics` page is just text the app serves at a known address.
- Anyone can read it — your terminal today, a monitoring system in production.
- Scraping on a schedule turns moments into trends.

## Why This Matters

Logs answer "what happened?". Metrics answer "how much, how fast, is it normal?". You need both. Alerts fire on metrics long before a customer writes in.

## Break It

Stop the container and run the scrape loop. Every read fails. That silence is what your monitoring feels when an app is down — which is why monitoring also watches the scraper itself.

## Think About This

Counters go up (orders_total). Gauges go up and down (memory in use). Which one would you use for "requests waiting in the queue"?

## Challenge

Make orders_total actually grow: change the loop so a second container adds 1 to the number in the metrics file every few seconds, then watch your snapshots.log show the trend.

## Success Criteria

- You can serve a metrics page from a container.
- You can read it from inside and from the host.
- You can scrape it on a schedule into a history.

## Next up

S5.3.1 — Convert a Fat Python Image Into a Distroless One.
