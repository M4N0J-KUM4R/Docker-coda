## Situation

You are on call for a small shop website. Monday morning, customers say the site is broken. You
check the servers. Docker says the container is "Up". Everything looks fine. But the app inside is
frozen. It does not answer anyone.

Docker only knows if the process is alive. It does not know if the app is doing its job. That is
what a health check is for.

## Your Task

1. Run the app container and see that Docker only says "Up".
2. Add a health check so Docker can test the app for real.
3. Break the app and watch Docker mark it "unhealthy".
