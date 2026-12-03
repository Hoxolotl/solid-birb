defmodule SolidBirbWeb.HealthControllerTest do
  use SolidBirbWeb.ConnCase, async: true

  test "GET /api/health returns 200 with status ok", %{conn: conn} do
    conn = get(conn, ~p"/api/health")
    assert json_response(conn, 200) == %{
             "status" => "ok",
             "app" => "solid-birb",
             "version" => "0.1.0"
           }
  end
end
