defmodule SolidBirb do
  @moduledoc """
  solid-birb — a Solid protocol server built with Elixir/OTP and Phoenix.

  Contexts and business logic live under `lib/solid_birb/`; the web
  interface under `lib/solid_birb_web/`. Currently an API-only Phoenix
  skeleton (roadmap phase 1): no storage, no LDP endpoints yet.
  """

  @version "0.1.0"

  @doc "Returns the application version."
  def version, do: @version
end
