import Config
import Dotenvy

source!([".env", System.get_env()])

if System.get_env("PHX_SERVER") do
  config :weather_api_app, WeatherApiAppWeb.Endpoint, server: true
end



config :weather_api_app, WeatherApiAppWeb.Endpoint,
  http: [port: env!("PORT", :integer, 4000)]

config :weather_api_app, :redis_url, env!("REDIS_URL", :string, "redis://localhost:6379")


if config_env() == :prod do
  secret_key_base =
    System.get_env("SECRET_KEY_BASE") ||
      raise """
      environment variable SECRET_KEY_BASE is missing.
      You can generate one by calling: mix phx.gen.secret
      """

  host = System.get_env("PHX_HOST") || "example.com"

  config :weather_api_app, :dns_cluster_query, System.get_env("DNS_CLUSTER_QUERY")

  config :weather_api_app, WeatherApiAppWeb.Endpoint,
    url: [host: host, port: 443, scheme: "https"],
    http: [
      ip: {0, 0, 0, 0, 0, 0, 0, 0}
    ],
    secret_key_base: secret_key_base
end
