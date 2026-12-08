# alpha-lab

**Status:** active. Published campaign evidence lives here; regenerating an active evidence index is planned for Phase 7.

Sanitized campaign reports, qualification snapshots, and lab-owned eval scenarios for [Alpha](https://github.com/bstruong/alpha). Alpha is a headless evaluation harness: deterministic graders (exit codes, assertions, AST checks, schema validation), no LLM judges, against any OpenAI-compatible endpoint (llama-server, vLLM, Ollama, and similar). Aimed at operators and contributors who publish or consume those artifacts.

Clone Alpha to run campaigns. Publish sanitized outputs here.

## Quick start

```bash
# Harness (Alpha) + this lab checkout
git clone https://github.com/bstruong/alpha.git
git clone https://github.com/bstruong/alpha-lab.git

# Any OpenAI-compatible chat completions base
export OPENAI_BASE_URL="http://127.0.0.1:8080/v1"
export ALPHA_ROOT="/path/to/alpha-lab"

# From the Alpha checkout: zero-model integrity (no GPU required)
bin/alpha doctor
bin/alpha oracle --scenario ikigai-dot

# Client-side checks in this repo (validators and report shape)
./scripts/validate-phase3-evidence-rules.sh
./scripts/validate-phase7-scaffold.sh
./scripts/render-outcome-report.py --fixture scripts/fixtures/sample-summary.json | head
```

Graded model campaigns run as Watchtower Jobs in the lab environment. Laptops may launch and monitor; they do not host graded runners. See [`docs/fresh-campaigns-after-deploy.md`](docs/fresh-campaigns-after-deploy.md).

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

## Contributing

See [`CONTRIBUTING.md`](CONTRIBUTING.md).

## License

[MIT](LICENSE).
