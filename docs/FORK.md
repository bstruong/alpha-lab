# Lab split: alpha-lab vs friday-labs

After the FRIDAY cutover, lab evidence is split by domain:

| Lab | Owns |
|---|---|
| [`alpha-lab`](https://github.com/bstruong/alpha-lab) (this repo) | Alpha **coding** campaign reports, coding qualification archives, mixed historical capability maps, shared protocol scaffolding |
| [`friday-labs`](https://github.com/bstruong/friday-labs) | **Ops / Sapphire / ikigai-dot** scenarios, baselines, campaign reports, and ops qualification archives |

## What moved to friday-labs

- `scenarios/ikigai-dot` (+ held-out fixtures and baselines)
- Timestamped reports for `email-triage`, `pii-scrubbing`, `ocr-extraction`,
  `vault-*`, and `ikigai`
- Ops-role qualification archives (`triager`, `sanitizer`, `extractor`, `crm_ops`)

## What stays here

- Coding reports (`ruby` / `frontend` / `hotwire` / `ledger` / `scoped` /
  `qwen36` / related) and coding-role qualification archives
- Mixed historical capability maps and named evaluation rollups
- Shared protocol docs, schemas, and client validators (text updated to point
  ops campaigns at friday-labs)

## Drift

Manual only. No sync bots between the labs. Publish new ops evidence only to
friday-labs; publish new coding evidence only here.
