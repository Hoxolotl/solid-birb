# solid-birb

A [Solid](https://solidproject.org/) protocol server, built with Erlang/OTP and Elixir, using the Phoenix web framework.

## Status

Early scaffold. The project frame is established and the Spiral Developer
process governs this repository (see `../spiral-developer/`); Solid protocol
endpoints are not implemented yet.

## Requirements

- Erlang/OTP 27 or later
- Elixir 1.18.0 or later

## Build and test

```sh
mix deps.get
mix compile --warnings-as-errors
mix test
```

## Run

```sh
mix phx.server
```

Then `curl http://localhost:4000/api/health` returns `{"status":"ok",...}`.

## Development process

This repository follows the [Spiral Developer](../spiral-developer/) methodology:
`.spiral/` holds the human-facing causal artifacts and the machine-readable
Turtle causal graph; cycles run on `spiral/CYC-*` branches and integrate into
`main` via reviewed pull requests. Run `spiral validate` (from
`../spiral-developer/bin/spiral.mjs`) before causal commits.

## License

MIT — see [LICENSE](LICENSE).
