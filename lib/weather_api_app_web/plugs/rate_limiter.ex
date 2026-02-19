defmodule WeatherApiAppWeb.Plugs.RateLimiter do
  import Plug.Conn
  use WeatherApiAppWeb, :controller

  def init(opts), do: opts

  def call(conn, _opts) do
    ip = conn.remote_ip |> Tuple.to_list() |> Enum.join(".")

    case WeatherApiApp.RateLimit.hit(ip, 60_000, 100) do
      {:allow, _count} ->
        conn

      {:deny, _limit} ->
        conn
        |> put_status(:too_many_requests)
        |> json(%{status: false, error: "rate limit exceeded"})
        |> halt()
    end
  end
end
