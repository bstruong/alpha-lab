# Ops trust (DISABLED)

**Status:** disabled as of Phase 0 (benchmark simplification).

There is **no active evidence index**, and therefore **no** `Own` or
**Unattended** routes. Every role is **Review required** until a fresh pinned
qualification campaign meets `schemas/statistical-protocol.v1.yml` after
Phases 0-6 deploy. Phase 7 scaffolding (protocol, report shape, held-out seeds)
does **not** enable routes by itself.

Ops / Sapphire / ikigai evidence and trust tables now live in
[`friday-labs`](https://github.com/bstruong/friday-labs). This file remains the
fail-closed stub for alpha-lab consumers.

| Role | Primary local model | Band | Notes |
|---|---|---|---|
| `triager` | - | Review required | Ops evidence → friday-labs |
| `extractor` | - | Review required | Ops evidence → friday-labs |
| `sanitizer` | - | Review required | Ops evidence → friday-labs |
| `crm_ops` | - | Review required | Ops evidence → friday-labs |
| `vault_extractor` | - | Review required / Do not delegate | Sapphire evidence → friday-labs |
| `vault_sanitizer` | - | Review required / Do not delegate | Sapphire evidence → friday-labs |
| `recon_ops` | - | Review required / Do not delegate | Not evaluated for unattended use |
| `scoped_coder` / `coder` / `ruby_coder` / `frontend_coder` / `hotwire_coder` / `ledger_coder` | - | Review required | Coding archive only in this repo; no active index |

## Invariants

- Do **not** accept local model output unattended on schema OK.
- Do **not** regenerate an active evidence index or enable **Unattended**
  from archived `qualifications/archive-v2-pre-simplification/` records.
- Graded benchmark suites execute **only** as Watchtower/homelab campaign
  Jobs. Laptops and workstations are launch/monitor clients only and must
  not host graded runners.
- Historical shipping JSON under `qualifications/archive-*` is audit data,
  not routing authority.
- Do **not** publish ops/Sapphire/ikigai campaign artifacts back into this
  repo; send them to friday-labs.

See `notes/frontier_local_handoff.md` and [`docs/FORK.md`](../docs/FORK.md).
