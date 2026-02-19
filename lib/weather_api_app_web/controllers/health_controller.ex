defmodule WeatherApiAppWeb.HealthController do
  use WeatherApiAppWeb, :controller

  def health(conn, _params) do
    json(conn, %{
      status: "ok"
    })
  end

end
