# alpha-lab

Sanitized campaign reports and qualification snapshots from [Alpha](https://github.com/bstruong/alpha), a headless evaluation harness for self-hosted open-weight LLMs.

The harness and graders live in Alpha. Graders are deterministic (exit codes, assertions, AST checks, schema validation). There are no LLM judges. Clone Alpha to run campaigns; publish sanitized outputs here.

## Layout

- `reports/`: Sanitized campaign write-ups (timestamped Alpha run reports, named evaluation docs, and related JSON under `reports/runs/`).
- `qualifications/`: Archived qualification snapshots. There is no active evidence index; regenerating one is planned for Phase 7.
- `scenarios/`: Lab-owned eval batteries (currently `ikigai-dot`, with tasks and held-out fixtures).
- `baselines/`: Oracle-pass and nop-fail integrity artifacts keyed by scenario and harness hashes.
- `docs/`: Protocol, provenance, and Phase 7 scaffolding guides (planned evidence path, not a live index).
- `notes/`: Campaign operator notes and ops-trust status.
- `schemas/`: Versioned statistical protocol schema for planned Phase 7 campaigns.
- `scripts/`: Client-side validators and baseline recorder (not graded runners).

Shared Alpha batteries (`email-triage`, vault and ledger scenarios, and similar) live in the Alpha repo. Promote sanitized reports and quals here after Watchtower campaigns.

## How to read a report

1. Open a file under `reports/`. Timestamped files look like `YYYYMMDDTHHMMSSZ-<scenario>.md`. Named `*_REPORT.md` / capability-map files are rollups or historical write-ups.
2. Read the header table for scenario, model, preset, and pass counts.
3. Use the task breakdown table for per-task verdicts. Sibling JSON under `reports/` and `reports/runs/` holds machine-readable run data when present.
4. Treat capability maps and historical scorecards as archives. An active evidence index is planned (Phase 7), not present in this repo.

## Sanitization

No personal emails, LAN/Tailscale IPs, MAC addresses, secrets, private hostnames, or real bank identifiers. Prefer neutral placeholders such as `<apiserver-hostname>` and `<node-ip>`. Loopback `127.0.0.1` is fine.

## License

[MIT](LICENSE).
