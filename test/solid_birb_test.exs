defmodule SolidBirbTest do
  use ExUnit.Case, async: true

  test "version/0 returns the scaffold version" do
    assert SolidBirb.version() == "0.1.0"
  end

  test "RDF media types are registered for later content negotiation" do
    assert MIME.type("ttl") == "text/turtle"
    assert MIME.type("jsonld") == "application/ld+json"
  end
end
