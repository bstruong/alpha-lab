# Campaign notes — 2026-12-02 react-coding

Lab consumer run of [Alpha](https://github.com/bstruong/alpha) against the shared OpenAI-compatible lab ingress (JARVIS wake/lease via [homelab-k3s](https://github.com/bstruong/homelab-k3s)). Graded `FROM=react` only for `qwen36-coder-hybrid` and `glm47-reap`.

**Not qualified.** Notes-only — no top-level `qualifications/*__shipping.json` from this campaign (promote blocked; dirty Alpha worktree + `ALPHA_PROMOTE_LAB=0`). Failures are model/task outcomes, not infra.

## Job

| Field | Value |
| --- | --- |
| Job | `alpha-campaign-20261202-010515` |
| Phase | Complete (exit 0) |
| Wall | ~13m (`01:05` → `01:18` UTC) |
| Trials | **13 PASS / 1 FAIL / 0 INVALID** (14 graded) |
| Infra regressions | None (doctor OK; baked `node_modules`; no npm fail-fast) |
| `FROM` | `react` |

## Pins

| Item | Value |
| --- | --- |
| Alpha | `a06ce4308df39c9eafcda8acc4d3364267c1657c` ([alpha#59](https://github.com/bstruong/alpha/pull/59)) |
| Homelab | `200c996c151a9aa4842e2a2a1895ef17e425bac2` |
| Alpha-lab | `cc655dc4701f4f1e608218baccd322486866f2e5` |
| Runner image digest | `sha256:a222a5f79d57f6f63f3180f95de027699d91510a46cbca966bd4f5a9ffb9d9ce` |
| Models | `qwen36-coder-hybrid`, `glm47-reap` |

Runner bake: image env `ALPHA_WEB_REACT_NODE_MODULES` with `vitest` + `react` present. Entrypoint set `ALPHA_LAB_ROOT` (required after alpha#58).

## Early verify

- Job Running; lease acquired; JARVIS healthy
- Entrypoint hollow: skip ruby-suite guard for `FROM=react` (expected); campaign started `react-coding` (dirs present; map-script hollow assert OK)
- `bin/alpha doctor` OK (Ruby / Pi / Chrome / JARVIS)
- No npm fail-fast (baked node_modules used)
- First graded trial: `hello-prop` PASS

## Scores (14 graded trials)

| Model | Shipping | Measurement | INVALID |
| --- | --- | --- | --- |
| `qwen36-coder-hybrid` | **1/2** | **5/5** | 0 |
| `glm47-reap` | **2/2** | **5/5** | 0 |

**Campaign totals: 13 PASS / 1 FAIL / 0 INVALID**

### Only FAIL

| Field | Value |
| --- | --- |
| Model / profile | `qwen36-coder-hybrid` · shipping |
| Run | `20261202T010511Z-react-coding` |
| Task | `controlled-input` (L1, `react_state`, scaffold `named_file`) |
| Fail class | `unknown` (product verifier fail; suite + stable_paths OK) |
| What went wrong | Vitest product assert failed: rendered a React synthetic event object as a child (`value={e}` style mistake) instead of `e.target.value`. Same task **PASS** on qwen measurement and on glm shipping+measurement. |

Plan success bar: shipping 2/2 **both** models — **not met** (qwen 1/2). Measurement ≥75% — **met** (both 100%).

## Capability TL;DR vs Stimulus frontend (Nov 13)

| Ladder | Shipping | Measurement |
| --- | --- | --- |
| Frontend (Stimulus) Nov 13 | both **2/2** | qwen **4/4**, glm **3/4** (L2 filter `unknown`) |
| React (this Job) | glm **2/2**, qwen **1/2** | both **5/5** through L3 |

Read: self-hosted models **can write small React components under review** on this Vite/JS ladder. glm cleared shipping+measurement cleanly and faster. qwen’s single miss was a classic controlled-input bug on shipping only — not infra, not wrong-file thrash. React L1–L3 looks **at least as strong as Stimulus mid-ladder**, with less filter flakiness than glm’s Nov 13 frontend miss; still **notes-only** (no qualify/promote). Unattended React and L4 multi-file slices remain out of scope.

## Runs

- `20261202T010511Z-react-coding` — qwen shipping
- `20261202T010730Z-react-coding` — qwen measurement
- `20261202T011543Z-react-coding` — glm shipping
- `20261202T011636Z-react-coding` — glm measurement

## Notes

- Suite/runner stable for `FROM=react`: doctor OK; hollow ruby-suite skip expected; graded trials used baked node_modules.
- No slim per-trial `reports/` promoted here. Durable record is this note only.
- Do **not** treat this campaign as shipping qualification evidence.
