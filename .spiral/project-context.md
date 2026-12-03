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

Status: **Complete**

Human-confirmed complete on: 2026-12-03, intake conversation recorded as SRC-20261203-BIRB-3; frame interpreted in UND-20261203-BIRB-4; confirmed by the human's choice of "Confirm frame + minimal scaffold" as the first cycle goal (CYC-20261203-BIRB-2).

| Required topic | Disposition | Notes / source |
|---|---|---|
| Purpose, users/stakeholders, goals | Dispositioned | Solid protocol server ("a solid server", SRC-20261203-BIRB-3; interpretation UND-20261203-BIRB-4). Users: Solid app developers/end users; not further specified |
| Current posture | Dispositioned | Greenfield — repository started 2026-12-03 with the Spiral bootstrap (root commit `defdc6e`) |
| Important outcomes / metrics | Dispositioned | Deferred with reason: no metrics defined yet; first outcome is a verifiable scaffold (REQ-20261203-BIRB-5); Solid spec conformance targets are the key future metric, scope TBD |
| Consequential prior decisions / reversibility | Dispositioned | See table below |
| Invariants / commitments | Dispositioned | Immutable causal Git history; one `spiral/CYC-*` branch per repository-changing cycle; `main` receives only accepted, validated merges |
| Known / tolerated problems | Dispositioned | None known — no legacy code |
| Reliable feedback / reality sources | Dispositioned | Human collaborator (repo owner); `mix test`/`mix compile`; `spiral validate`; future: Solid spec conformance tests |
| Knowledge gaps / affinity needs | Dispositioned | Solid spec feature scope, storage model, hosting model — see "Areas needing affinity" |
| Relevant future direction | Dispositioned | Build the Solid server incrementally; exact feature scope decided at next-cycle planning |
| Risk-discovery / metric-profile disposition | Dispositioned | No bundled risk-discovery/metric profile selected for now; reconsider when feature work starts |
| Integration target / pre-merge validation | Dispositioned | See "Integration context" below |

## Integration context

Authoritative integration branch/ref: `main`

Integration/review boundary: GitHub pull requests against `main` on `origin` (https://github.com/Hoxolotl/solid-birb.git)

Spiral pre-merge validation: `spiral validate integration --base <main-tip> --head <cycle-tip> --base-branch main --head-branch <cycle-branch>` run locally before proposing integration; CI workflow not yet configured

## Intended users

Developers of Solid apps and their end users (Solid pod users). Not yet confirmed in detail — refine when feature scope is chosen.

## Current direction

Governing roadmap (phases 0–14) recorded; phases 0–1 complete (checklist EXT-20261203-BIRB-16; API-only Phoenix skeleton IMP-20261203-BIRB-21 boots, `GET /api/health` 200). Next: phase 2 (RDF layer). First meaningful milestone = phases 1–5: a read/write LDP server on local filesystem storage.

## Governing plans / roadmaps

| Plan / durable reference | Authority / status | Current position | Reconsider / review trigger |
|---|---|---|---|
| Phased roadmap, phases 0–14 (SRC-20261203-BIRB-13, interpreted as UND-20261203-BIRB-14) | Human-confirmed 2026-12-03 — governing plan | Phases 0–1 done (CYC-20261203-BIRB-12, CYC-20261203-BIRB-18); next: phase 2 (RDF layer); first milestone = phases 1–5 | Re-read before every next-cycle selection; revise explicitly, never silently |

## Project goals and important outcomes

| Outcome / metric | Why it matters | Desired/acceptable level | Current evidence / unknown |
|---|---|---|---|
| Verifiable base (compiles, tests green) | Every later cycle needs it | `mix test` green on every cycle branch | EVD-20261203-BIRB-10 (cycle CYC-20261203-BIRB-2) |
| Solid protocol conformance | Core purpose of the project | Community Solid test suites (solid-contrib) as a later gate (roadmap phase 11) | HTTP surface characterized in EXT-20261203-BIRB-16; suites not yet run |
| Causal graph validity | Trust-but-verify process integrity | `spiral validate` ok | Passing as of CYC-20261203-BIRB-2 |

## Project posture

Greenfield, exploratory. New project started 2026-12-03; no existing code.

## Consequential prior decisions

| Decision / commitment | Why it still matters | Reversibility / exit cost | Source/confidence |
|---|---|---|---|
| Adopt Spiral Developer as governing process | Shapes all cycle/artifact/Git practice | Reversible prospectively | Human instruction 2026-12-03 / Explicit |
| Stack: Erlang/OTP >= 27, Elixir >= 1.18.0, Phoenix framework | Constrains all implementation | High exit cost once code exists | SRC-20261203-BIRB-3 / Explicit |
| Adopt Muze engineering culture (CUL-20261203-BIRB-6) | Shapes underdetermined engineering choices | Defeasible; replaceable | Human decision 2026-12-03 / Explicit |
| Adopt human-impact-and-epistemic warning profile (WPF-20261203-BIRB-7) | Inspection lens for consequential patterns | Replaceable | Human decision 2026-12-03 / Explicit |
| License: MIT (assumed, matching methodology repo) | Legal terms of the repo | Changeable but should be settled early | Inferred / flagged for human correction |

## Core concepts / vocabulary

| Term | Meaning | Source/confidence |
|---|---|---|
| Solid server | Server implementing the Solid protocol (linked-data pods) | Inferred from "a solid server" + project name (UND-20261203-BIRB-4) / Evidenced but open to correction |

## Active engineering culture

| Culture/profile | Version/source | Applicability here | Why active here | Local deviations |
|---|---|---|---|---|
| Muze engineering culture | CUL-20261203-BIRB-6 @ commit 67f0761078613f25f2198b9abdf019a5cf633b0f (vendored from methodology repo CUL-MUZE-001) | All solid-birb engineering choices it covers | Human-adopted 2026-12-03 | None yet |

## Active warning profiles

| Warning profile | Version/source | Applicability here | Why active here | Local deviations |
|---|---|---|---|---|
| Human impact and epistemic | WPF-20261203-BIRB-7 @ commit 67f0761078613f25f2198b9abdf019a5cf633b0f (vendored from methodology repo WPF-HUMAN-001) | Consequential decisions per its significance gate | Human-adopted 2026-12-03 | None yet |

## Intake risk-discovery profiles

| Profile / custom lens | Use / exclude / defer | Applicability here | Why |
|---|---|---|---|
| Bundled profiles (`profiles/risk-discovery/*`, `profiles/metrics/*` in methodology repo) | Deferred | Reconsider at feature-cycle planning | No feature work yet; no profile selected |

## Intake metric profiles

| Profile / custom metric lens | Use / exclude / defer | Applicability here | Why |
|---|---|---|---|
| None selected | Deferred | Reconsider when Solid conformance targets are chosen | Metrics unknown |

## Important current constraints

| Constraint | Source | Why it matters |
|---|---|---|
| Erlang/OTP >= 27, Elixir >= 1.18.0, Phoenix framework | SRC-20261203-BIRB-3 | Toolchain and deps |
| Git history is immutable evidence; causal commits never amended/rebased/squashed | Spiral Developer git-workflow | Preserves causal provenance |
| Repository-changing cycles work on a `spiral/CYC-*` branch; `main` receives only accepted, validated cycle merges | Spiral Developer git-workflow | Review boundary |
| `spiral validate` must pass before causal commits touching Turtle | Spiral Developer causal-validation | Prevents malformed provenance entering history |
| v1 storage: local filesystem (roadmap phase 3: file-based first; Oxigraph/Postgres only if evidence demands) | SRC-20261203-BIRB-13 | Storage backend choice |

## Important dependencies / external systems

| Dependency | Role | Replaceability/constraint | Review scope |
|---|---|---|---|
| spiral-developer methodology repo (`../spiral-developer/`) | Governing process, templates, `spiral` CLI, ontology | Process dependency, not runtime dependency | Re-read relevant docs when process questions arise |
| hex.pm / Erlang-Ecosystem packages (Phoenix etc.) | Runtime dependencies of the Elixir project | Standard Elixir ecosystem | At each cycle touching deps |

## Known / tolerated problems and risks

| Concern | Current disposition | Evidence/source | Notes |
|---|---|---|---|
| Solid spec feature scope undecided | Investigate (next-cycle planning input) | UND-20261203-BIRB-4 remaining uncertainty | Highest-leverage open product question |
| "a solid server" interpretation could be wrong | Accepted for now, human-correctable | UND-20261203-BIRB-4 | Confirm at cycle evaluation |

## Reliable feedback / reality sources

| Source | What it can tell us | Limits / freshness |
|---|---|---|
| Human collaborator (repo owner) | Intent, priorities, acceptance | Primary authority on meaning of intent |
| `mix compile` / `mix test` | Build and behavior verification | Local, per-cycle |
| `spiral validate` | Causal graph integrity | Local, per-commit |
| Solid specification / conformance tests | Protocol correctness (future) | Not yet wired in |

## Areas needing affinity / human guidance

| Area | What is poorly understood | Useful people/sources |
|---|---|---|
| Solid protocol HTTP surface | Characterized for Protocol/WAC/Solid-OIDC (EXT-20261203-BIRB-16); ACP, LDN, and Solid Notifications specs not yet read; LDP referenced but not separately read | EXT-20261203-BIRB-16; spec URLs in SRC-20261203-BIRB-15 |
| Storage backend / hosting model | Where pod data lives, deployment target | Human collaborator |

## Known legacy areas

| Area/capability | Confidence | Notes |
|---|---|---|
| None | — | No legacy code |

## Later possibilities

- Solid spec conformance test suite integration.
- Phoenix web interface for pod browsing.
- CI with Spiral integration validation on GitHub.

## Durable non-goals

- Not a general-purpose web framework or generic file server; the product boundary is the Solid protocol server.

## Links

- Methodology: `../spiral-developer/` (README.md, AGENTS.md, docs/)
- Spiral CLI: `../spiral-developer/bin/spiral.mjs` (run from this repo; allocator state in `.git/spiral/`, workspace `BIRB`)
- Active cycle: CYC-20261203-BIRB-2 on branch `spiral/CYC-20261203-BIRB-2-project-frame-scaffold`
