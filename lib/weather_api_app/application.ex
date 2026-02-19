defmodule WeatherApiApp.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {DNSCluster, query: Application.get_env(:weather_api_app, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: WeatherApiApp.PubSub},
      {Finch, name: WeatherApiApp.Finch},
      %{id: :redix, start: {Redix, :start_link, [Application.fetch_env!(:weather_api_app, :redis_url), [name: :redix]]}},
      {WeatherApiApp.RateLimit, url: Application.fetch_env!(:weather_api_app, :redis_url)},
      WeatherApiAppWeb.Endpoint
    ]

    opts = [strategy: :one_for_one, name: WeatherApiApp.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @impl true
  @spec config_change(any(), any(), any()) :: :ok
  def config_change(changed, _new, removed) do
    WeatherApiAppWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
