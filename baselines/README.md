# Scenario integrity baselines (oracle-pass / nop-fail)

Qualification promotion (Phase 7) **requires** matching baseline artifacts for
the exact **scenario content hash** and harness revision. Phase 3 only scaffolds
the process and records real control runs: it does **not** invent green results
and does **not** publish an active evidence index.

## Where baselines live

| Domain | Location |
|---|---|
| Ops / Sapphire / `ikigai-dot` | [`friday-labs` baselines](https://github.com/bstruong/friday-labs) |
| Future alpha-lab coding scenarios | `baselines/<scenario_id>/` in this repo |

This directory currently holds the **process documentation** only. Ops/ikigai
oracle-pass / nop-fail artifacts moved to friday-labs with the FRIDAY cutover.

## Required pair (per scenario)

| Artifact | Expected outcome | Purpose |
|---|---|---|
| `oracle-pass__<scenario_hash>__<harness_rev>.json` | all tasks pass | Graders accept the committed solutions |
| `nop-fail__<scenario_hash>__<harness_rev>.json` | empty agent gets no credit | Nop must not pass; scored fails preferred (harness may still classify JSON missing-output under `exit_reason=nop` as infra-invalid: recorded honestly, not inventing green) |

Both files must embed:

- `scenario_id`
- `scenario_hash` (sha256-path-bytes-v1 over `scenarios/<id>/` excluding `held_out/`)
- `fixture_set_hash` (from `scenarios/<id>/held_out/fixture_set.yml` when present)
- `harness_repo` / `harness_rev` / `harness_dirty`
- `recorded_at` (UTC)
- raw command outcomes (pass/fail counts): never hand-edited to green

## Record (diagnostic / Watchtower Job)

Prefer recording inside a Watchtower campaign Job. A laptop may run the same
script only as a **non-promotable diagnostic**:

```bash
# Ops/ikigai baselines: use a friday-labs checkout as the lab root.
export ALPHA_LAB_ROOT=/path/to/friday-labs   # or a future coding lab root here
export ALPHA_REPO=/path/to/alpha             # or friday harness when applicable
./scripts/record-scenario-baselines.sh <scenario_id>
```

Artifacts land under `$ALPHA_LAB_ROOT/baselines/<scenario_id>/`.

## Validate before any future promote

```bash
./scripts/validate-phase3-evidence-rules.sh
# Later (Phase 7 promote path / qualify gate):
# require oracle-pass + nop-fail for the current scenario_hash + harness_rev
```

Absence of a matching pair ⇒ **Not evaluated** / refuse promote. Do not
regenerate `qualifications/manifest.json` or Unattended views in Phases 0-6.
