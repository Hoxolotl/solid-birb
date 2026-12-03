---
id: CYC-20261203-BIRB-2
---

# Cycle: project frame + minimal verifiable scaffold

Repository branch: `spiral/CYC-20261203-BIRB-2-project-frame-scaffold`
Branch verified: verified 2026-12-03 — `git branch --show-current` returns `spiral/CYC-20261203-BIRB-2-project-frame-scaffold`, matching active cycle `CYC-20261203-BIRB-2` (re-checked before each semantic causal commit and at evaluation).

## Analyze

Project state / prior evaluation that makes this cycle relevant: greenfield repository; only the Spiral bootstrap exists on `main` (root commit `defdc6e`: `.spiral/project.ttl`, `.spiral/project-context.md` as CTX-20261203-BIRB-1, ontology, empty artifact directories). No product code, no build, no README/LICENSE. Intake conversation on 2026-12-03 produced the first human-confirmed frame (see SRC-20261203-BIRB-3).

Important risk / uncertainty / desired movement: without a confirmed frame and a compilable scaffold, every later cycle would build on unverifiable assumptions. The most valuable uncertainty to reduce first is the project frame itself plus a toolchain-verified minimal slice.

Relevant human direction / feedback: human intake answers 2026-12-03 — solid-birb is a Solid server; Erlang/OTP 27+ and Elixir 1.18+ with the Phoenix framework; adopt Muze engineering culture and the human-impact-and-epistemic warning profile; first cycle = confirm frame + minimal scaffold.

Governing higher-level plan / direction: `None`.

Current position in that plan: not applicable — no governing multi-cycle plan exists yet; this cycle does not invent one.

## Plan

### Cycle goal

Establish the human-confirmed project frame for solid-birb (intake marked Complete in project context, culture + warning profile adopted with exact versions) and land a minimal, verifiable Elixir/Phoenix project scaffold (mix project, smoke test, README, LICENSE, .gitignore) so subsequent cycles have a real, testable base.

### Commitment boundary

Human confirmed this goal in the 2026-12-03 intake conversation (answer to "What should the first Spiral cycle achieve?": "Confirm frame + minimal scaffold"). That confirmation authorizes execution within this goal and its non-goals.

### Why now / why this cycle boundary

Greenfield project: one observation (toolchain works, frame is coherent) invalidates little but unblocks everything; a single coherent boundary covering frame + scaffold can be judged as one unit (`mix test` green, `spiral validate` ok, frame Complete). No reason to split further.

### Plan continuity decision

`no governing plan` — first cycle of the project.

### Current starting evidence

- `main` @ `defdc6e`: only `.spiral/` bootstrap + ontology; `git ls-tree -r main --name-only` shows no build files.
- Intake answers 2026-12-03 (SRC-20261203-BIRB-3).
- Toolchain: Erlang/OTP and Elixir installed via Homebrew during this cycle (OTP 29.x, Elixir 1.20.x — satisfies OTP 27+ / Elixir 1.18+ constraints).

### Evaluation basis

- `mix deps.get && mix compile --warnings-as-errors && mix test` all pass on the cycle branch.
- `spiral validate` passes on the worktree.
- Project context intake state is `Complete` with every required topic explicitly dispositioned.
- Human review of the integrated branch (PR/evaluation surface).

### Likely work

1. SRC/UND/REQ artifacts capturing intent and the first-cycle request.
2. Vendor the Muze culture profile and human-impact-and-epistemic warning profile into `.spiral/` with local IDs; adopt them from `project.ttl` with exact commit references.
3. Update `project-context.md` to intake `Complete` with the confirmed frame.
4. Scaffold: `mix.exs` (app `:solid_birb`, `elixir: "~> 1.18"`, phoenix dep), `lib/solid_birb.ex`, `test/`, `README.md`, `LICENSE`, `.gitignore`.
5. DES/IMP/EVD causal artifacts + semantic commits; verification evidence from real command runs.

### Explicit non-goals

- Solid protocol implementation (any endpoints, storage, auth, WAC/ACP, notifications).
- Full Phoenix application wiring (endpoint, router, views, assets, database).
- CI workflow setup on GitHub.
- Choosing the exact Solid spec feature scope (next-cycle planning input).

### Pause / re-plan conditions

- Elixir/OTP toolchain cannot be installed or hex.pm is unreachable (scaffold verification impossible) — surface to human.
- Evidence contradicts the confirmed frame (e.g. "solid server" means something materially different than the Solid protocol).
- Human re-scopes the goal.

## Act

Important artifacts / semantic commits produced:

- SRC-20261203-BIRB-3 (intake conversation), UND-20261203-BIRB-4 (project frame interpretation), REQ-20261203-BIRB-5 (this cycle's request)
- CUL-20261203-BIRB-6 (vendored Muze engineering culture, adopted), WPF-20261203-BIRB-7 (vendored human-impact-and-epistemic warning profile, adopted)
- CTX-20261203-BIRB-1 revised: intake Complete, frame recorded
- DES-20261203-BIRB-8 (scaffold design), IMP-20261203-BIRB-9 (scaffold), EVD-20261203-BIRB-10 (verification evidence)

Material implementation decisions or deviations from the initial likely work:

- Toolchain installed via mise (Erlang/OTP 29.1.3, Elixir 1.20.5 precompiled) instead of Homebrew, because `/opt/homebrew` is not writable by this user; satisfies the OTP >= 27 / Elixir >= 1.18 constraints.
- LICENSE assumed MIT with the repo owner as copyright holder — flagged for human correction at evaluation.
- Phoenix is pinned as a dependency in `mix.exs` but no Phoenix app tree (endpoint/router/assets/DB) was generated — deferred by design.

Semantic commits on this branch: `063bd17` (cycle open), `e86110a` (SRC-20261203-BIRB-3), `fde34f4` (UND-20261203-BIRB-4), `5f2ae82` (REQ-20261203-BIRB-5), `67f0761` (CUL-20261203-BIRB-6 + WPF-20261203-BIRB-7 vendored), `bf5be67` (CTX intake Complete + graph adoptions), `79f990c` (DES-20261203-BIRB-8), `2a4ffd0` (IMP-20261203-BIRB-9 + scaffold), `2ed9674` (EVD-20261203-BIRB-10). Branch/cycle correspondence re-verified (`git branch --show-current`) before every commit.

Out-of-scope discoveries retained for later: Solid spec feature scope (highest-leverage open product question); Phoenix app wiring; CI on GitHub; storage model.

## Evaluate

Integrated result against cycle goal:

- Frame confirmed and recorded: CTX-20261203-BIRB-1 intake `Complete` (human-confirmed 2026-12-03); SRC/UND/REQ chain committed.
- Culture + warning profile vendored and adopted with exact commit references in `project.ttl` (`sd:adoptsCulture` → CUL-20261203-BIRB-6@`67f0761…`, `sd:adoptsWarningProfile` → WPF-20261203-BIRB-7@`67f0761…`).
- Minimal scaffold landed: `mix.exs` (`:solid_birb`, `elixir ~> 1.18`, `{:phoenix, "~> 1.8"}`), `lib/solid_birb.ex`, smoke test, README, LICENSE, .gitignore, `mix.lock`.

Evidence / acceptance result: EVD-20261203-BIRB-10 — `mix deps.get`, `mix compile --warnings-as-errors`, `mix test` (1 passed), `spiral validate` (11 turtle files, 314 triples) all green on this branch; branch check passed before each commit. Acceptance (ACC-20261203-BIRB-11) pending human evaluation.

Metric or risk movement: "verifiable base" outcome achieved; Solid spec scope remains the main recorded uncertainty (project-context, UND-20261203-BIRB-4).

What changed in our understanding: "a solid server" is interpreted as a Solid protocol server (recorded as interpretation, human-correctable); stack constraints confirmed satisfiable with OTP 29 / Elixir 1.20.5.

Surprises / model mismatches: none material. Homebrew path was not writable in this environment; mise provided the toolchain instead.

Known compromises: MIT license holder assumed (repo owner); Phoenix pinned as dep without app wiring.

Simplification review: scaffold is already minimal (one module, one test); no change warranted.

Unresolved issues within current goal: none.

Candidate next-cycle inputs (surface high-leverage assumptions only when material): decide Solid spec feature scope + conformance target (blocks all feature design); choose storage model; wire Phoenix endpoint/router as first vertical slice; add GitHub CI with Spiral integration validation.

Human evaluation / feedback: accepted 2026-12-03 by the repo owner (answer "1" to the acceptance question); acceptance recorded as ACC-20261203-BIRB-11. Flagged assumptions (Solid-protocol interpretation, MIT license holder) stand unless corrected later.

Cycle accepted, still open, or deliberately re-planned: **accepted 2026-12-03** — ready to propose for integration (push + PR to `main` with prospective integration validation).

## Process learning

- Bootstrapping a greenfield repo works best as: root commit with `.spiral` scaffold + ontology on `main`, then the first cycle on its own branch (this cycle).
- `spiral validate` needs the `sd:` ontology inside the consuming repo (we copied `ontology/spiral-developer.ttl`); otherwise vocabulary derivation fails.
- mise precompiled Erlang/Elixir was a fast, reliable toolchain path where Homebrew's prefix is not writable.
