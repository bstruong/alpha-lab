# Campaign notes — 2026-12-02 react-coding JS re-run

Lab consumer re-run of [Alpha](https://github.com/bstruong/alpha) against the shared OpenAI-compatible lab ingress (JARVIS wake/lease via [homelab-k3s](https://github.com/bstruong/homelab-k3s)). Graded `FROM=react` for `qwen36-coder-hybrid` and `glm47-reap` (JS `react-coding` scores below; this pin’s stage order also continued into `react-ts`).

**Not qualified.** Notes-only — no top-level `qualifications/*__shipping.json` from this campaign (promote blocked; dirty Alpha worktree + `ALPHA_PROMOTE_LAB=0`). Failures are model/task outcomes, not infra.

## Job

| Field | Value |
| --- | --- |
| Job | `alpha-campaign-20261202-020249` |
| Phase | Complete (exit 0) |
| Wall | ~34m (`02:02` → `02:36` UTC; JS ~02:02→02:21, then TS+manifest) |
| `FROM` | `react` |
| JS trials | **13 PASS / 1 FAIL / 0 INVALID** (14 graded) |
| Infra regressions | None (doctor OK; baked `node_modules`; no npm fail-fast) |

## Pins

| Item | Value |
| --- | --- |
| Alpha | `b264f3e6d287ad0a5ce1cfe6377fc72502adc011` ([alpha#62](https://github.com/bstruong/alpha/pull/62); pre-L4 / pre-#63) |
| Homelab | `a541407c4dab8146f2c0970a395513e4cd7e4231` ([homelab#47](https://github.com/bstruong/homelab-k3s/pull/47)) |
| Alpha-lab | `872ce4afb10260fc5d93dd24077a4d67d6a427c7` |
| Runner image digest | `sha256:bfeb994433026174ab1288b7d40f9cdd6d25ea0a82c8beeebc490d858a8703b8` |
| Models | `qwen36-coder-hybrid`, `glm47-reap` |

Runner bake: image env `ALPHA_WEB_REACT_NODE_MODULES` + `ALPHA_WEB_REACT_TS_NODE_MODULES` with `vitest` + `react` present. Entrypoint set `ALPHA_LAB_ROOT`.

## Scores (14 graded JS trials)

| Model | Shipping | Measurement | INVALID |
| --- | --- | --- | --- |
| `qwen36-coder-hybrid` | **2/2** | **4/5** | 0 |
| `glm47-reap` | **2/2** | **5/5** | 0 |

**Campaign totals (JS): 13 PASS / 1 FAIL / 0 INVALID**

### Only FAIL

| Field | Value |
| --- | --- |
| Model / profile | `qwen36-coder-hybrid` · measurement |
| Run | `20261202T020724Z-react-coding` |
| Task | `controlled-input` (L1, `react_state`, scaffold `named_file`) |
| Fail class | `unknown` (product verifier fail; suite + stable_paths OK) |
| What went wrong | Vitest product assert failed: rendered a React synthetic event object as a child (`value={e}` style mistake) instead of `e.target.value`. Same task **PASS** on qwen shipping and on glm shipping+measurement. |

## vs prior JS campaign `alpha-campaign-20261202-010515` (13/1/0)

| | Prior | This re-run |
| --- | --- | --- |
| Totals | 13/1/0 | **13/1/0** |
| qwen shipping `controlled-input` | FAIL | **PASS** |
| qwen measurement `controlled-input` | PASS | **FAIL** |
| glm | clean 7/7 | clean 7/7 |

qwen shipping `controlled-input` did **not** fail again; the single miss moved to measurement with the same product-verifier failure mode. Not infra.

## Runs (JS)

- `20261202T020359Z-react-coding` — qwen shipping
- `20261202T020724Z-react-coding` — qwen measurement
- `20261202T021816Z-react-coding` — glm shipping
- `20261202T021916Z-react-coding` — glm measurement

## Notes

- Suite/runner stable for `FROM=react`: doctor OK; hollow ruby-suite skip expected; graded trials used baked node_modules.
- Do **not** treat this campaign as shipping qualification evidence.
- Pre-L4 pin (`slice-note-board` lands in alpha#63 / `a23a0179…`).
