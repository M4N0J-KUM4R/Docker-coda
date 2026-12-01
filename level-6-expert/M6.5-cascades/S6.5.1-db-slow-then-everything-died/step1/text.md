Incident archaeology: rebuild the order of failure from timestamps. Logs lie about causes, never
about times:

```bash
docker logs --timestamps s651-db | tail -5
docker logs --timestamps s651-api1 | tail -5
docker logs --timestamps s651-api2 | tail -5
```{{exec}}

Put the lines in one mental timeline. The db's answers already arrive slowly (one every 0.5s under
load). The apis show a pattern: attempts every 2 seconds with no pause after failure — retry, retry,
retry.

### Hint

> **Hint:** Ask of each log line: is this a SYMPTOM or a CAUSE? "query timeout" is a symptom.
> "retrying IMMEDIATELY" is a cause wearing a symptom's clothes.
