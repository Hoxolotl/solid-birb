---
id: CYC-20261203-BIRB-12
---

# Cycle: phase 0 spec study — Solid HTTP requirements checklist + governing roadmap

Repository branch: `spiral/CYC-20261203-BIRB-12-spec-study`
Branch verified: verified 2026-12-03 — `git branch --show-current` returns `spiral/CYC-20261203-BIRB-12-spec-study`, matching active cycle `CYC-20261203-BIRB-12` (re-checked before each semantic causal commit and at evaluation).

## Analyze

Project state / prior evaluation that makes this cycle relevant: CYC-20261203-BIRB-2 merged into `main` via PR #1 (merge `9ea89ef`); scaffold compiles, `mix test` green, `spiral validate` ok on main. The human supplied a 15-phase roadmap (SRC-20261203-BIRB-13) whose phase 0 is exactly this cycle: study the Solid protocol, WAC, and WebID-OIDC specs and map every HTTP requirement (methods, headers, status codes) to a checklist.

Important risk / uncertainty / desired movement: every later phase depends on knowing the normative HTTP surface precisely; getting it wrong early would invalidate downstream design. This is the highest-leverage upstream uncertainty. Storage decision: local filesystem. Conformance: community Solid test suite as a later gate (phase 11).

Relevant human direction / feedback: "Ok I merged the PR on github. Lets do the next step." + the phased roadmap table (SRC-20261203-BIRB-13).

Governing higher-level plan / direction: the human-provided phased roadmap (phases 0–14), recorded in project context as the governing plan during this cycle.

Current position in that plan: phase 0.

## Plan

### Cycle goal

Execute roadmap phase 0: study the Solid protocol, WAC, and WebID-OIDC specifications and produce a durable HTTP requirements checklist (methods, headers, status codes per operation), recorded as Spiral artifacts; record the roadmap as the governing multi-phase plan in project context.

### Commitment boundary

Human instruction 2026-12-03: "Lets do the next step" with the roadmap table defining phase 0 as the next step. This is an investigation cycle producing artifacts, not product code.

### Why now / why this cycle boundary

Phase 0 precedes all build phases and its output (the checklist) is the evaluation contract for phases 1–5. One coherent boundary: spec set read + checklist accepted. No code, so no product-behavior risk.

### Plan continuity decision

`continue` — this cycle executes phase 0 of the governing roadmap.

### Current starting evidence

- main @ 9ea89ef: scaffold (mix.exs with phoenix ~> 1.8, smoke test), .spiral graph valid.
- Roadmap table from the human (SRC-20261203-BIRB-13): phases 0–14; storage = filesystem; conformance = community Solid test suites (phase 11).
- Spec URLs: https://solidproject.org/TR/protocol , https://solid.github.io/web-access-control-spec/ , https://solid.github.io/webid-oidc-spec/

### Evaluation basis

- Checklist artifact (EXT-20261203-BIRB-16) maps HTTP methods, headers, and status codes for each spec operation, with spec section references.
- Human review/acceptance of the checklist and of the roadmap recorded as governing plan.
- `spiral validate` ok; branch/cycle checks pass.

### Likely work

1. SRC-20261203-BIRB-13: roadmap conversation (retained). UND-20261203-BIRB-14: interpretation (governing plan, v1 milestone = phases 1–5, storage, conformance).
2. Fetch and read the three specs; SRC-20261203-BIRB-15 records the spec set (referenced).
3. EXT-20261203-BIRB-16: HTTP requirements checklist derived from the specs.
4. Update project context: governing plans table, storage/conformance dispositions.

### Explicit non-goals

- No product code changes (phase 1 Phoenix skeleton is the next cycle).
- No conformance suite execution yet (phase 11).
- No auth/WAC implementation (phases 6–8 later).

### Pause / re-plan conditions

- Specs unreachable or materially ambiguous → surface to human.
- Roadmap interpretation wrong (e.g. v1 milestone different from phases 1–5) → return to discourse.

## Act

(Filled during Act.)

## Evaluate

(Filled at evaluation.)

## Process learning

(Filled at evaluation.)
