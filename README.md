# sg-vul-app-webhook-dispatcher

Webhook dispatcher: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-messaging`
- Version: 2.0.0

## Build

```
docker build -t webhook-dispatcher .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.
