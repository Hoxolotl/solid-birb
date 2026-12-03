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

Important artifacts / semantic commits produced (all on this branch, branch check passed before each):

- `075bf8b` — cycle open (CYC-20261203-BIRB-12)
- `b7e64fe` — SRC-20261203-BIRB-13 (human roadmap, retained verbatim)
- `1d7989f` — UND-20261203-BIRB-14 (roadmap = governing plan; phase 0 next; v1 milestone = phases 1–5; storage = filesystem; conformance = community suites later)
- `85fe190` — SRC-20261203-BIRB-15 (spec set: Solid Protocol v0.11.0 TR 2024-05-12; WAC editor's draft 2026-04-20 v1.1.0; Solid-OIDC editor's draft 2026-07-20)
- `9428f72` — EXT-20261203-BIRB-16 (HTTP requirements checklist: 63 protocol items P-1..P-63, 35 WAC items W-1..W-35, 21 OIDC items O-1..O-21, discovery/status/header summaries, gap notes)
- `1a46584` — CTX-20261203-BIRB-1 updated (roadmap recorded as governing plan, current position phase 0, storage + conformance dispositions)

Material implementation decisions or deviations: none — investigation cycle, no product code. Spec extraction was delegated to a child agent reading the full spec dumps; output reviewed and committed as EXT-20261203-BIRB-16. WebID-OIDC's old URL (webid-oidc-spec) blocks automated access; the current editor's draft is at solid.github.io/solid-oidc/ (recorded in SRC-20261203-BIRB-15).

Out-of-scope discoveries retained for later: ACP spec not yet read (Protocol allows WAC and/or ACP); LDN and Solid Notifications Protocol not read (roadmap phase 12); LDP (w3.org/TR/ldp) referenced but not separately read; write success codes (200/201/204) and POST Location not pinned by the specs — decide per LDP/community practice at phase 4 design.

## Evaluate

Integrated result against cycle goal:

- Roadmap recorded as the governing plan in project context (CTX-20261203-BIRB-1 @ `1a46584`), position = phase 0.
- Spec set recorded with exact versions/URLs (SRC-20261203-BIRB-15 @ `85fe190`).
- HTTP requirements checklist delivered (EXT-20261203-BIRB-16 @ `9428f72`): per-spec tables of methods/headers/status codes with section references, cross-spec discovery mechanisms, status-code and header summaries, and explicit gap list.

Evidence / acceptance result: `spiral validate` ok at every commit (17 turtle files, 360 triples at branch tip); branch/cycle correspondence verified before each commit. Checklist reviewed against the spec dumps by extraction + review. Acceptance pending human evaluation.

Metric or risk movement: the highest-leverage upstream uncertainty (normative HTTP surface) is now characterized and version-pinned; phases 1–5 can be designed against EXT-20261203-BIRB-16 instead of assumptions.

What changed in our understanding: Solid Protocol v0.11.0 removed the Slug requirement; WAC has a newer editor's draft (2026-04-20, v1.1.0) than its TR; Solid-OIDC's current home is solid.github.io/solid-oidc; ACP/LDN/notifications remain unread by design (later phases).

Surprises / model mismatches: none material. Write success codes are genuinely unspecified (gap, not oversight).

Known compromises: checklist covers the three specs the roadmap named; ACP/LDN/notifications deliberately deferred.

Simplification review: no code affected; nothing to simplify.

Unresolved issues within current goal: none.

Candidate next-cycle inputs: phase 1 (API-only Phoenix skeleton, "app boots" evaluation); phase 1 open design choice — `mix phx.new --no-ecto --no-html`-style generation vs a hand-rolled minimal API-only mix project (culture: simplest adequate structure).

Human evaluation / feedback: accepted 2026-12-03 by the repo owner (reviewed the presented evaluation, then confirmed phase 1 as the next cycle); acceptance recorded as ACC-20261203-BIRB-17.

Cycle accepted, still open, or deliberately re-planned: **accepted 2026-12-03** — ready to propose for integration (push + PR to `main` with prospective integration validation).

## Process learning

- Reading long external specs works well by fetching to text and delegating extraction to a child agent with a precise output contract; the result is reviewable and committable as one artifact.
- Record spec versions/dates at fetch time (SRC) — editor's drafts move; the checklist must know which version each requirement came from.
