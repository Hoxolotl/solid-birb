# This file is responsible for configuring your application
# and its dependencies with the aid of the Config module.
#
# This configuration file is loaded before any dependency and
# is restricted to this project.

# General application configuration
import Config

config :solid_birb,
  generators: [timestamp_type: :utc_datetime]

# Configure the endpoint
config :solid_birb, SolidBirbWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [json: SolidBirbWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: SolidBirb.PubSub

# Register RDF media types so later phases can content-negotiate
# text/turtle and application/ld+json (Solid Protocol: RDF sources MUST
# be servable as text/turtle or application/ld+json — EXT-20261203-BIRB-16 P-48).
config :mime, :types, %{
  "text/turtle" => ["ttl"],
  "application/ld+json" => ["jsonld"]
}

# Configure Elixir's Logger
config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Use Jason for JSON parsing in Phoenix
config :phoenix, :json_library, Jason

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{config_env()}.exs"
