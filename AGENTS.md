# solid-birb — Agent Instructions

This repository is a [Solid](https://solidproject.org/) protocol server written in Elixir on Erlang/OTP with the Phoenix web framework (API-only; no HTML/Ecto).

## Governing process: Spiral Developer

This project is governed by the **Spiral Developer** methodology, whose repository lives at `../spiral-developer/` (sibling of this repo). Read its `README.md` and `AGENTS.md` first. In particular:

- Work happens in explicit cycles: Analyze → Plan → Act → Evaluate. Each repository-changing cycle runs on one branch `spiral/CYC-*` created from `main`; `main` only receives accepted cycles via reviewed pull requests. Never amend/rebase/squash causal commits; correct prospectively with new commits.
- Before consequential execution, agree one coherent cycle goal with the human (that confirmation is the commitment boundary).
- Durable causal artifacts (sources, understandings, requests, designs, implementations, evidence, acceptance, cycles) live under `.spiral/` as Markdown plus companion Turtle resources; the RDF union is the canonical causal graph. Allocate new artifact IDs with the `spiral` CLI (`../spiral-developer/bin/spiral.mjs allocate <TYPE>`), never by scanning for the next number.
- Run `spiral validate` (from `../spiral-developer/bin/spiral.mjs`, with an rdflib-capable python3 on PATH) after changing any `.spiral/**/*.ttl` and **before** the causal commit; before merging a cycle, run `spiral validate integration --base main --head <cycle-branch> --base-branch main --head-branch <cycle-branch>`.
- Verify the actual branch (`git branch --show-current`) matches the active `CYC-*` before each semantic commit.
- Commits: concise semantic subjects; credit AI work with a `Co-Authored-By` trailer; the human stays in the author/committer fields.
- The human-provided phased roadmap (`.spiral/sources/SRC-20261203-BIRB-13.md`) is the governing plan; re-read it and the project context (`.spiral/project-context.md`) before proposing the next cycle. The Solid HTTP requirements checklist is `.spiral/constraints/EXT-20261203-BIRB-16.md`.
- Adopted profiles: Muze engineering culture (`.spiral/culture.md`) and the human-impact-and-epistemic warning profile (`.spiral/warning-profiles/WPF-20261203-BIRB-7.md`). Apply the culture to underdetermined choices; apply the warning profile's significance gate to consequential ones.

## Project guidelines

- Use the `mix precommit` alias when done with changes and fix any pending issues.
- Use the already included `:req` (`Req`) library for HTTP requests; avoid `:httpoison`, `:tesla`, and `:httpc`.

### Elixir guidelines

- Elixir lists do not support index-based access via the access syntax; use `Enum.at`, pattern matching, or `List`.
- Variables are immutable but rebindable; bind `if`/`case`/`cond` results to a variable — you cannot rebind inside the expression.
- Never nest multiple modules in the same file.
- Never use map access syntax (`changeset[:field]`) on structs; access fields directly or use higher-level APIs.
- Use the standard library for date/time; never install extra dependencies unless asked.
- Don't use `String.to_atom/1` on user input (memory-leak risk).
- Predicate function names end in `?`, not `is_`.
- OTP primitives like `DynamicSupervisor`/`Registry` require `name:` in the child spec.
- Prefer `Task.async_stream/3` for concurrent enumeration with back-pressure.

### Mix guidelines

- Read task docs/options before using a task (`mix help task_name`).
- Debug tests with `mix test test/my_test.exs` or `mix test --failed`.
- `mix deps.clean --all` is almost never needed; avoid it.

### Test guidelines

- Use `start_supervised!/1` to start processes in tests.
- Avoid `Process.sleep/1` / `Process.alive?/1`; use `Process.monitor/1` + `assert_receive {:DOWN, ...}`, or `_ = :sys.get_state/1` to synchronize.

### Phoenix guidelines (API-only app)

- Router `scope` blocks carry an optional alias prefix for routes; mind module prefixes to avoid duplicates.
- `Phoenix.View` is not needed or included with Phoenix; don't use it.
- This app is API-only: no LiveView, no HTML layouts, no `core_components`. Controllers use `use SolidBirbWeb, :controller` with JSON formats.
