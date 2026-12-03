defmodule SolidBirbTest do
  use ExUnit.Case, async: true

  test "version/0 returns the scaffold version" do
    assert SolidBirb.version() == "0.1.0"
  end
end
