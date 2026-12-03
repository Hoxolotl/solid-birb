---
id: CTX-20261203-BIRB-1
---

# Project Context

## Purpose

Long-lived context that helps an agent understand the project without pretending to be a complete history.

## Project

Name: solid-birb

Repository/baseline: https://github.com/Hoxolotl/solid-birb.git (branch `main`)

Project causal-graph namespace: `https://github.com/Hoxolotl/solid-birb/spiral/`

Development process: Spiral Developer (methodology repository at `../spiral-developer/`)

## Intake state

Status: **Incomplete** <!-- Incomplete | Complete | Stale -->

Human-confirmed complete on: <!-- date / reference, or leave blank while incomplete -->

This is a greenfield project (repository started 2026-12-03 with the Spiral bootstrap). The durable project frame is being established conversationally; no legacy brownfield intake applies.

| Required topic | Disposition | Notes / source |
|---|---|---|
| Purpose, users/stakeholders, goals | Pending | |
| Current posture | Pending | |
| Important outcomes / metrics | Pending | |
| Consequential prior decisions / reversibility | Pending | |
| Invariants / commitments | Pending | |
| Known / tolerated problems | Pending | |
| Reliable feedback / reality sources | Pending | |
| Knowledge gaps / affinity needs | Pending | |
| Relevant future direction | Pending | |
| Risk-discovery / metric-profile disposition | Pending | |
| Integration target / pre-merge validation | Pending | |

<!-- Pending is not a valid final disposition. Unknown / Not relevant / Deferred with reason are valid explicit outcomes. While Status is Incomplete or Stale, surface the remaining Pending topics in every user-visible response while intake remains active. -->

## Integration context

Authoritative integration branch/ref: `main`

Integration/review boundary: GitHub pull requests against `main` on `origin` (https://github.com/Hoxolotl/solid-birb.git)

Spiral pre-merge validation: `spiral validate integration --base <main-tip> --head <cycle-tip> --base-branch main --head-branch <cycle-branch>` run locally before proposing integration; CI workflow not yet configured

<!-- Local cycle acceptance means ready to propose for integration. Before merge, validate the actual current target + candidate or the hosting platform's exact prospective merged result. -->

## Intended users

Pending intake.

## Current direction

Pending intake — Spiral Developer process bootstrapped 2026-12-03; first cycle goal to be agreed with the human.

## Governing plans / roadmaps

| Plan / durable reference | Authority / status | Current position | Reconsider / review trigger |
|---|---|---|---|
| None yet | — | — | — |

<!-- Optional: use when a multi-cycle implementation plan, migration sequence, roadmap, or equivalent human-confirmed direction actually governs future cycle choices. Do not invent a long-range plan for ceremony. Re-read the referenced plan before selecting a next cycle; recent discoveries may revise it but should not silently replace it. -->

## Project goals and important outcomes

<!-- Include qualitative outcomes as well as metrics. Unknown/unmeasured is a valid state. -->

| Outcome / metric | Why it matters | Desired/acceptable level | Current evidence / unknown |
|---|---|---|---|
| | | | |

## Project posture

Greenfield — new project, no existing code. This is context, not a maturity score.

## Consequential prior decisions

| Decision / commitment | Why it still matters | Reversibility / exit cost | Source/confidence |
|---|---|---|---|
| Adopt Spiral Developer as governing process | Shapes all future cycle work, artifact, and Git-history practice | Reversible; process can be replaced prospectively | Human instruction 2026-12-03 / Explicit |

## Core concepts / vocabulary

| Term | Meaning | Source/confidence |
|---|---|---|
| | | |

## Active engineering culture

| Culture/profile | Version/source | Applicability here | Why active here | Local deviations |
|---|---|---|---|---|
| None adopted yet | — | — | Pending human decision | — |

<!-- In Turtle, use sd:adoptsCulture when exact culture-version provenance is materially useful. -->

## Active warning profiles

| Warning profile | Version/source | Applicability here | Why active here | Local deviations |
|---|---|---|---|---|
| None adopted yet | — | — | Pending human decision | — |

<!-- In Turtle, use sd:adoptsWarningProfile. Warning profiles are replaceable inspection lenses, not culture or automatic blockers. -->

## Intake risk-discovery profiles

| Profile / custom lens | Use / exclude / defer | Applicability here | Why |
|---|---|---|---|
| Pending human decision | | | |

<!-- Plain Markdown discovery prompts are enough for now. A selected profile does not prove that its candidate risks exist. -->

## Intake metric profiles

| Profile / custom metric lens | Use / exclude / defer | Applicability here | Why |
|---|---|---|---|
| Pending human decision | | | |

## Important current constraints

| Constraint | Source | Why it matters |
|---|---|---|
| Git history is immutable evidence; causal commits are never amended/rebased/squashed | Spiral Developer git-workflow | Preserves causal provenance |
| Repository-changing cycles work on a `spiral/CYC-*` branch; `main` receives only accepted, validated cycle merges | Spiral Developer git-workflow | Keeps review boundary aligned with agreed cycle goals |

## Important dependencies / external systems

| Dependency | Role | Replaceability/constraint | Review scope |
|---|---|---|---|
| spiral-developer methodology repo (`../spiral-developer/`) | Governing process, templates, `spiral` CLI, ontology | Process dependency, not runtime dependency | Re-read relevant docs when process questions arise |

## Known / tolerated problems and risks

| Concern | Current disposition | Evidence/source | Notes |
|---|---|---|---|
| | Accepted / Deferred / Investigate / Unknown | | |

## Reliable feedback / reality sources

| Source | What it can tell us | Limits / freshness |
|---|---|---|
| Human collaborator (repo owner) | Intent, priorities, acceptance | Primary authority on meaning of intent |

## Areas needing affinity / human guidance

| Area | What is poorly understood | Useful people/sources |
|---|---|---|
| Whole project | Everything — greenfield; purpose/stack/users not yet established | Human collaborator |

## Known legacy areas

| Area/capability | Confidence | Notes |
|---|---|---|
| None | — | No legacy code |

## Later possibilities

<!-- Record without designing for them now. -->

## Durable non-goals

## Links

- Methodology: `../spiral-developer/` (README.md, AGENTS.md, docs/)
- Spiral CLI: `../spiral-developer/bin/spiral.mjs` (run from this repo; allocator state lives in `.git/spiral/`, workspace `BIRB`)
