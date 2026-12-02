# Campaign notes — 2026-12-02 react-coding L4

Lab consumer run of [Alpha](https://github.com/bstruong/alpha) against the shared OpenAI-compatible lab ingress (JARVIS wake/lease via [homelab-k3s](https://github.com/bstruong/homelab-k3s)). Graded `FROM=react` (JS then TS) for `qwen36-coder-hybrid` and `glm47-reap` with measurement `max_rung: L4` (`slice-note-board`).

**Not qualified.** Notes-only — no top-level `qualifications/*__shipping.json` (promote blocked; dirty Alpha worktree + `ALPHA_PROMOTE_LAB=0`). Failures are model/task outcomes, not infra.

## Job

| Field | Value |
| --- | --- |
| Job | `alpha-campaign-20261202-023927` |
| Phase | Complete (exit 0) |
| Wall | ~44m (`02:39` → `03:23` UTC) |
| `FROM` | `react` (also ran `react-ts`) |
| Trials | **31 PASS / 1 FAIL / 0 INVALID** (32 graded) |
| Infra regressions | None (doctor OK; baked node_modules; no npm fail-fast) |

## Pins

| Item | Value |
| --- | --- |
| Alpha | `a23a0179bc3b1e429cdb4e787995954ac2e84075` ([alpha#63](https://github.com/bstruong/alpha/pull/63)) |
| Homelab | `a541407c4dab8146f2c0970a395513e4cd7e4231` |
| Alpha-lab | `872ce4afb10260fc5d93dd24077a4d67d6a427c7` |
| Runner image digest | `sha256:bfeb994433026174ab1288b7d40f9cdd6d25ea0a82c8beeebc490d858a8703b8` |
| Models | `qwen36-coder-hybrid`, `glm47-reap` |

## Scores

| Suite | Model | Shipping | Measurement | L4 `slice-note-board` |
| --- | --- | --- | --- | --- |
| JS | qwen | **2/2** | **6/6** | **PASS** |
| JS | glm | **2/2** | **5/6** | **FAIL** |
| TS | qwen | **2/2** | **6/6** | **PASS** |
| TS | glm | **2/2** | **6/6** | **PASS** |

### Only FAIL

| Field | Value |
| --- | --- |
| Model / profile | `glm47-reap` · JS measurement |
| Run | `20261202T025711Z-react-coding` |
| Task | `slice-note-board` (L4, `react_vertical_slice`, scaffold `pm_ticket`) |
| Fail class | `unknown` (product verifier fail) |
| What went wrong | Product assert on tagged-note / exact tag filter (`expected false to be true`). PASS on qwen JS+TS and glm TS. |

## Runs

- `20261202T024039Z-react-coding` — qwen JS shipping
- `20261202T024240Z-react-coding` — qwen JS measurement
- `20261202T025605Z-react-coding` — glm JS shipping
- `20261202T025711Z-react-coding` — glm JS measurement
- `20261202T030055Z-react-coding-ts` — qwen TS shipping
- `20261202T030316Z-react-coding-ts` — qwen TS measurement
- `20261202T031809Z-react-coding-ts` — glm TS shipping
- `20261202T031909Z-react-coding-ts` — glm TS measurement

## Notes

- Do **not** treat this campaign as shipping qualification evidence.
- L4 multi-file slice is reachable under review for qwen (both ladders) and glm (TS); glm JS L4 remains the single miss.
