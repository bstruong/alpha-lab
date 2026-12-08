# Cursor rules usage (alpha-lab)

Lightweight, free-tooling review baseline. No paid LLM APIs or hosted review services.

| Path | Role |
|------|------|
| `.cursor/rules/code-review.mdc` | Shrek-style five-check review rubric for agents/humans |
| `scripts/check-diff-size.sh` | Local/CI LOC gate (`MAX` env, default 150) |
| `.github/workflows/review.yml` | PR check: LOC gate + sticky `Verdict:` comment |

**Local gate:** `./scripts/check-diff-size.sh origin/main`

**Override:** label a PR `large-change-approved` to bypass the CI size fail (review still posts a sticky comment).
