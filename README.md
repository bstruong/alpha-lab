# alpha-lab

Sanitized **coding** campaign reports and qualification snapshots from
[Alpha](https://github.com/bstruong/alpha), a headless evaluation harness for
self-hosted open-weight LLMs.

The harness and graders live in Alpha. Graders are deterministic (exit codes,
assertions, AST checks, schema validation). There are no LLM judges. Clone Alpha
to run campaigns; publish sanitized coding outputs here.

## Ownership split

| Concern | Repo |
|---|---|
| Alpha coding evidence (ruby / frontend / hotwire / ledger / scoped / related) | **This repo** (`alpha-lab`) |
| Ops / Sapphire / ikigai-dot scenarios, baselines, and campaign evidence | [`friday-labs`](https://github.com/bstruong/friday-labs) |
| Evaluation harness (`bin/alpha`, graders) | [`alpha`](https://github.com/bstruong/alpha) |

Ops, Sapphire (`vault-*`), and ikigai evidence formerly published here now live
in **friday-labs**. Do not reintroduce those scenario trees or ops campaign
reports into this repo.

See [`docs/FORK.md`](docs/FORK.md).

## Layout

- `reports/`: Sanitized **coding** campaign write-ups (timestamped Alpha run
  reports, named evaluation docs, mixed historical capability maps, and related
  JSON under `reports/runs/`).
- `qualifications/`: Archived **coding** qualification snapshots. There is no
  active evidence index; regenerating one is planned for Phase 7.
- `scenarios/`: Placeholder for future **coding** lab batteries. Ops/ikigai
  scenarios live in friday-labs.
- `baselines/`: Integrity-baseline process docs. Ops/ikigai baseline artifacts
  live in friday-labs.
- `docs/`: Protocol, provenance, and Phase 7 scaffolding guides (shared shape;
  ops campaigns run from friday-labs).
- `notes/`: Campaign operator notes and trust status.
- `schemas/`: Versioned statistical protocol schema for planned Phase 7 campaigns.
- `scripts/`: Client-side validators and baseline recorder (not graded runners).

Shared Alpha coding batteries live in the Alpha repo. Promote sanitized coding
reports/quals here after Watchtower campaigns. Promote ops/Sapphire/ikigai
evidence to friday-labs instead.

## How to read a report

1. Open a file under `reports/`. Timestamped files look like
   `YYYYMMDDTHHMMSSZ-<scenario>.md`. Named `*_REPORT.md` / capability-map files
   are rollups or historical write-ups (including mixed historical maps).
2. Read the header table for scenario, model, preset, and pass counts.
3. Use the task breakdown table for per-task verdicts. Sibling JSON under
   `reports/` and `reports/runs/` holds machine-readable run data when present.
4. Treat capability maps and historical scorecards as archives. An active
   evidence index is planned (Phase 7), not present in this repo.

## Sanitization

No personal emails, LAN/Tailscale IPs, MAC addresses, secrets, private
hostnames, or real bank identifiers. Prefer neutral placeholders such as
`<apiserver-hostname>` and `<node-ip>`. Loopback `127.0.0.1` is fine.

## License

[MIT](LICENSE).
