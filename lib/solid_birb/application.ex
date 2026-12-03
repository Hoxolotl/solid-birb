defmodule SolidBirb.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      SolidBirbWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:solid_birb, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: SolidBirb.PubSub},
      # Start a worker by calling: SolidBirb.Worker.start_link(arg)
      # {SolidBirb.Worker, arg},
      # Start to serve requests, typically the last entry
      SolidBirbWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: SolidBirb.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    SolidBirbWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
