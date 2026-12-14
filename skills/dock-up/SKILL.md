---
name: dock-up
description: Generate and start the local Docker Compose stack of one repository with dock, after the person agrees. Writes .dock/ in that repository.
license: MIT
disable-model-invocation: true
---

# Start a repository's local stack

Brokspace never writes in a workspace member. This skill is the exception, and
only for the one member the person names, after they say yes.

## Steps

1. Ask which member, if it was not named. One at a time.
2. `dock --version` and `docker --version`. A missing one: say so and stop.
3. Show the plan, read only: `dock detect <folder> --plan`. Summarize the
   services, ports and anything `dock` flags. Do not continue without a yes.
4. Say what will be written (`.dock/` in `<folder>`: compose file, `.env`,
   seeds) and that containers will use ports on this machine. Ask.
5. `cd <folder> && dock init -y`. To start: ask again, then `dock up`.
6. Relay the printed status (services, ports, UI links) and the `Notes`. Stop.

## When it fails

`dock doctor`, then `dock logs <service> --tail 50`. Fix, then `dock up`.
Another member's stack on the same port: say which, do not stop it yourself.

## Rules

- Never hand-edit `docker-compose.yml`. Change the selection with
  `dock add <id>`, `dock remove <id>` or `dock init -y --services a,b`.
- `dock down -v` deletes data: ask first, naming the volumes.
- Never print `.dock/.env` or other values: name the variables. To wire the
  app on the host, `dock env`, and tell the person to export it themselves.
- Whether `.dock/` is committed is the person's choice: say so, decide nothing.
- Keep output small: `--json`, `-q`, `--tail`. Do not paste raw logs.
