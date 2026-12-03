# Contributing to alpha-lab

Thanks for helping. This repo holds sanitized Alpha campaign evidence, lab-owned scenarios, and client-side validators. The harness itself lives in [Alpha](https://github.com/bstruong/alpha).

## Before you open a PR

1. Keep artifacts sanitized: no personal emails, LAN or Tailscale IPs, MAC addresses, secrets, private hostnames, or real bank identifiers.
2. Do not invent green qualifications or regenerate an active evidence index. That path is deferred to Phase 7.
3. Prefer small, reviewable diffs. Scenario task changes should keep shipping prompts and held-out fixtures aligned with the Alpha grader contracts.
4. Run the client-side checks that apply:

```bash
./scripts/validate-phase3-evidence-rules.sh
./scripts/validate-phase7-scaffold.sh
```

## Scenarios and baselines

- Lab-owned batteries live under `scenarios/`. Held-out fixtures under `held_out/` must never enter agent prompts or sandbox mounts.
- Integrity baselines are recorded with `./scripts/record-scenario-baselines.sh` (see [`baselines/README.md`](baselines/README.md)). Prefer Watchtower Job evidence for anything promotable.

## Docs tone

Write for operators and contributors using the project day to day.

## License

By contributing, you agree your changes are licensed under the [MIT License](LICENSE).
