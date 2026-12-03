---
id: CYC-20261203-BIRB-18
---

# Cycle: phase 1 — API-only Phoenix skeleton

Repository branch: `spiral/CYC-20261203-BIRB-18-phoenix-api-skeleton`
Branch verified: verified 2026-12-03 — `git branch --show-current` returns `spiral/CYC-20261203-BIRB-18-phoenix-api-skeleton`, matching active cycle `CYC-20261203-BIRB-18` (re-checked before each semantic causal commit and at evaluation).

## Analyze

Project state / prior evaluation that makes this cycle relevant: CYC-20261203-BIRB-12 (phase 0) merged into `main` via PR #2 (merge `22c3866`): governing roadmap recorded in project context, Solid HTTP requirements checklist EXT-20261203-BIRB-16 available as the design reference. main has a compiling minimal mix scaffold (`:solid_birb`, phoenix dep, smoke test).

Important risk / uncertainty / desired movement: the roadmap's first build step needs a Phoenix skeleton that boots. Risk: generator output may include more than needed (HTML/live-view/dashboard) — mitigate by generating API-only (`--no-ecto --no-html ...`) and keeping only what the goal needs.

Relevant human direction / feedback: roadmap phase 1 (SRC-20261203-BIRB-13): "New Phoenix app, API-only (no HTML router), config for JSON/Turtle responses; mix phx.new, Plug router, no ecto yet; test against: app boots." Human confirmed this cycle goal 2026-12-03 ("Confirm phase 1 as proposed").

Governing higher-level plan / direction: phased roadmap phases 0–14 (SRC-20261203-BIRB-13 / UND-20261203-BIRB-14), recorded in project context.

Current position in that plan: phase 1.

## Plan

### Cycle goal

Generate an API-only Phoenix skeleton (no HTML, no Ecto) with JSON/Turtle/JSON-LD response config, such that the app boots and a smoke test passes; record REQ/DES/IMP/EVD artifacts.

### Commitment boundary

Human confirmation 2026-12-03: "Confirm phase 1 as proposed" in response to the phase-1 goal proposal (which itself derives from the human-confirmed roadmap phase 1).

### Why now / why this cycle boundary

Phase 0 characterized the HTTP surface (EXT-20261203-BIRB-16); phase 1 proves the Phoenix stack end-to-end with the smallest bootable slice. One coherent boundary: skeleton boots + smoke test green. Splitting generator output review from boot verification would add ceremony without isolating a real uncertainty.

### Plan continuity decision

`continue` — executes phase 1 of the governing roadmap; first milestone remains phases 1–5.

### Current starting evidence

- main @ `22c3866`: `mix.exs` (app `:solid_birb`, `elixir ~> 1.18`, `{:phoenix, "~> 1.8"}`), `lib/solid_birb.ex`, smoke test, `.spiral/` graph valid (18 turtle files, 372 triples).
- EXT-20261203-BIRB-16 (requirements the skeleton must eventually serve; phase 1 needs only boot + a health route).
- Toolchain: Erlang/OTP 29.1.3, Elixir 1.20.5 (mise); hex installed.

### Evaluation basis

- `mix deps.get && mix compile --warnings-as-errors && mix test` green on the cycle branch.
- Server actually boots (`mix phx.server` under a timeout) and `GET /api/health` returns 200 JSON.
- Turtle/JSON-LD mime types registered (config) so later phases can negotiate `text/turtle` / `application/ld+json` (EXT P-48).
- `spiral validate` ok; branch/cycle checks pass before each commit.

### Likely work

1. REQ-20261203-BIRB-19 (phase-1 request, derivedFrom UND-20261203-BIRB-14).
2. Install `phx_new` archive; generate API-only app into a temp dir (`--no-ecto --no-html --no-mailer --no-dashboard --no-gettext`, app `:solid_birb`, module `SolidBirb`); move the relevant tree into the repo; merge mix.exs/.gitignore/config.
3. DES-20261203-BIRB-20: skeleton design (endpoint + API router + `/api/health`, mime config for turtle/ld+json, ConnCase smoke test; non-goals: RDF layer, storage, LDP endpoints, auth).
4. Implement; IMP-20261203-BIRB-21 with implementation locations.
5. EVD-20261203-BIRB-22: compile/test/boot/curl transcript + spiral validate.

### Explicit non-goals

- RDF parsing/serialization (phase 2), storage backend (phase 3), LDP endpoints (phase 4), content negotiation beyond mime registration (phase 5), auth/WAC (phases 6–8).
- CI setup; production config beyond dev/test.

### Pause / re-plan conditions

- `phx_new` generation fails or the generated tree can't be made API-only cleanly → surface to human.
- Boot/test failure that indicates a toolchain problem (not code) → stop and report.

## Act

(Filled during Act.)

## Evaluate

(Filled at evaluation.)

## Process learning

(Filled at evaluation.)
