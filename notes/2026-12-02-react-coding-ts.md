# Campaign notes — 2026-12-02 react-coding-ts

Lab consumer run of [Alpha](https://github.com/bstruong/alpha) against the shared OpenAI-compatible lab ingress (JARVIS wake/lease via [homelab-k3s](https://github.com/bstruong/homelab-k3s)). Graded `FROM=react-ts` only for `qwen36-coder-hybrid` and `glm47-reap`.

**Not qualified.** Notes-only — no top-level `qualifications/*__shipping.json` from this campaign (promote blocked; dirty Alpha worktree + `ALPHA_PROMOTE_LAB=0`). Failures would be model/task outcomes, not infra — none observed.

## Job

| Field | Value |
| --- | --- |
| Job | `alpha-campaign-20261202-013801` |
| Phase | Complete (exit 0) |
| Wall | ~15m (`01:37` → `01:52` UTC) |
| Trials | **14 PASS / 0 FAIL / 0 INVALID** (14 graded) |
| Infra regressions | None (doctor OK; baked TS+JS `node_modules`; no npm fail-fast) |
| `FROM` | `react-ts` |

## Pins

| Item | Value |
| --- | --- |
| Alpha | `53f225595afefda87d675bebe3ad5a83483321e8` ([alpha#61](https://github.com/bstruong/alpha/pull/61)) |
| Homelab | `e9d59994417ed6ff74247ef9115b37970d195399` (pin branch tip; [homelab#47](https://github.com/bstruong/homelab-k3s/pull/47)) |
| Alpha-lab | `e50c000a1b0fffcdd306c04f1eca0e14f38a2157` |
| Runner image digest | `sha256:bfeb994433026174ab1288b7d40f9cdd6d25ea0a82c8beeebc490d858a8703b8` |
| Models | `qwen36-coder-hybrid`, `glm47-reap` |

Runner bake: image env `ALPHA_WEB_REACT_NODE_MODULES` (JS) and `ALPHA_WEB_REACT_TS_NODE_MODULES` (TS) with `vitest` + `typescript` present under the TS tree. Entrypoint set `ALPHA_LAB_ROOT`.

## Early verify

- Job Running; lease acquired; JARVIS healthy
- Entrypoint hollow: skip ruby-suite guard for `FROM=react-ts` (expected); campaign started `react-coding-ts` (dirs present; map-script hollow assert OK)
- `bin/alpha doctor` OK (Ruby / Pi / Chrome / JARVIS)
- No npm fail-fast (baked node_modules used)
- First graded trial: `hello-prop` PASS

## Scores (14 graded trials)

| Model | Shipping | Measurement | INVALID |
| --- | --- | --- | --- |
| `qwen36-coder-hybrid` | **2/2** | **5/5** | 0 |
| `glm47-reap` | **2/2** | **5/5** | 0 |

**Campaign totals: 14 PASS / 0 FAIL / 0 INVALID**

Plan success bar: shipping 2/2 **both** models — **met**. Measurement ≥75% — **met** (both 100%).

## Capability TL;DR vs JS React (same day) and Stimulus (Nov 13)

| Ladder | Shipping | Measurement |
| --- | --- | --- |
| Frontend (Stimulus) Nov 13 | both **2/2** | qwen **4/4**, glm **3/4** (L2 filter `unknown`) |
| React JS (earlier Dec 2 Job) | glm **2/2**, qwen **1/2** | both **5/5** through L3 |
| React TS (this Job) | both **2/2** | both **5/5** through L3 |

Read: self-hosted models **cleared the Vite/TypeScript React L1–L3 ladder cleanly** under review on this Job. qwen’s earlier JS shipping miss on `controlled-input` did not recur on TS. glm remained fast and clean. Still **notes-only** (no qualify/promote). Unattended React and L4 multi-file slices remain out of scope.

## Runs

- `20261202T013906Z-react-coding-ts` — qwen shipping
- `20261202T014150Z-react-coding-ts` — qwen measurement
- `20261202T014934Z-react-coding-ts` — glm shipping
- `20261202T015039Z-react-coding-ts` — glm measurement

## Notes

- Suite/runner stable for `FROM=react-ts`: doctor OK; hollow ruby-suite skip expected; graded trials used baked TS node_modules.
- No slim per-trial `reports/` promoted here. Durable record is this note only.
- Do **not** treat this campaign as shipping qualification evidence.
