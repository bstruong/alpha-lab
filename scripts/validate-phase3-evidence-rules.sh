#!/usr/bin/env bash
# Client-side Phase 3 evidence-rule checks. Does not launch graded model runners.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

fail() { echo "FAIL: $*" >&2; exit 1; }
ok() { echo "OK: $*"; }
warn() { echo "WARN: $*"; }

echo "== Phase 3 lab evidence rules =="
echo "repo=$ROOT"

# 1) Still no active evidence index / Unattended views (Phase 7 only)
shopt -s nullglob
active_shipping=(qualifications/*__shipping.json)
[[ ${#active_shipping[@]} -eq 0 ]] || fail "active shipping JSON present: ${active_shipping[*]}"
[[ ! -e qualifications/manifest.json ]] || fail "active manifest present"
rg -n 'DISABLED|disabled' notes/OPS_TRUST.md >/dev/null || fail "OPS_TRUST not disabled"
ok "no active evidence index; OPS_TRUST remains disabled"

# 2) Ops/ikigai scenario trees must not return here (moved to friday-labs)
if [[ -d scenarios/ikigai-dot ]]; then
  fail "scenarios/ikigai-dot must not exist here; ops evidence lives in friday-labs"
fi
if [[ -d baselines/ikigai-dot ]]; then
  fail "baselines/ikigai-dot must not exist here; ops evidence lives in friday-labs"
fi
shopt -s nullglob
ops_reports=(reports/*email-triage* reports/*pii-scrubbing* reports/*ocr-extraction* reports/*vault-* reports/*ikigai*)
[[ ${#ops_reports[@]} -eq 0 ]] || fail "ops/Sapphire/ikigai reports present: ${ops_reports[*]}"
ok "no ops/ikigai scenario trees or matching campaign reports in alpha-lab"

# 3) Baseline process docs still present; artifacts for ops live in friday-labs
[[ -f baselines/README.md ]] || fail "missing baselines/README.md"
[[ -x scripts/record-scenario-baselines.sh ]] || fail "record-scenario-baselines.sh not executable"
rg -n 'friday-labs' baselines/README.md README.md docs/FORK.md >/dev/null \
  || fail "baselines/README + ownership docs must mention friday-labs for ops"
ok "baseline process documented; ops baselines pointed at friday-labs"

# 4) Watchtower-only graded runs still documented
rg -n 'Watchtower' qualifications/README.md baselines/README.md >/dev/null \
  || fail "Watchtower Job-only invariant missing from evidence docs"
ok "Watchtower Job-only graded-run boundary documented"

ok "Phase 3 evidence-rule validation passed"
