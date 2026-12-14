# brok-dock

Skills that map, and start, the local infrastructure of the repositories in a [Brokspace](https://github.com/brokspace/brok)
workspace, using [dock-local](https://github.com/paulowdev/dock-local) (`dock`), which detects databases, brokers,
caches, AWS services (emulated), identity providers and external APIs (stubbed) and generates a Docker Compose stack.

This is a **skill shard**: Markdown only. No process runs, it asks for no permissions and sends nothing. The
agent runs `dock`; `dock` does the detection, offline and deterministic.

| Skill | What you get |
|---|---|
| `/dock-detect` | For each member of the workspace, the infrastructure it needs to run locally, with evidence, and what members share. **Read only.** |
| `/dock-up` | Generates and starts the stack of **one** repository, after you agree. It writes `.dock/` in that repository. |

## Install

Needs brok 0.17 or newer and `dock` on your `PATH` (the shard does not install it: it needs Node 26 or newer, and
Docker to run the stacks; `dock detect` needs only Node). See dock-local's README to install it.

```sh
brok shard install https://github.com/brokspace/brok-dock
brok skill export          # makes the skills available to your coding agent
```

## Use

In a [Meta Workspace](https://github.com/brokspace/brok/blob/main/docs/meta-workspace.md) with your repositories as
members, ask your coding agent to run `/dock-detect`: you get one table per member and the services they share.
Then `/dock-up` for the member you want to run.

## What it will not do

- `/dock-detect` starts nothing and writes nothing. Detection is heuristic: it says "detected", and lists what it
  could not check.
- `/dock-up` is the only place Brokspace writes in a repository of yours, only the one you name, after it shows the plan
  and you say yes, and again before starting containers. It never runs `dock down -v` without asking, never edits the
  compose file by hand and never prints the values of `.dock/.env`.
- Your coding agent sends what it reads to its model: `dock` itself never calls an LLM.

## License

Licensed under the [MIT license](LICENSE). Release v0.1.0 remains available under `MIT OR Apache-2.0`.
Unless you explicitly state otherwise, any contribution intentionally submitted for inclusion in this
repository by you shall be licensed under the MIT license, without any additional terms or conditions.
dock-local is MIT licensed and is not part of this repository.
