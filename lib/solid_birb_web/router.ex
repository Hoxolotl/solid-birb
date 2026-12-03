defmodule SolidBirbWeb.Router do
  use SolidBirbWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", SolidBirbWeb do
    pipe_through :api

    get "/health", HealthController, :index
  end
end
