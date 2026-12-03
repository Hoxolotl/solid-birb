defmodule SolidBirbWeb.HealthController do
  use SolidBirbWeb, :controller

  def index(conn, _params) do
    json(conn, %{status: "ok", app: "solid-birb", version: SolidBirb.version()})
  end
end
