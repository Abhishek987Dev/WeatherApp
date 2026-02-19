import Config


config :weather_api_app, WeatherApiAppWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "TPUXNc0iFhhRhsJgPUGtjrqskxRFA+HeveJfe7HHvtdf71r9QleFNM7jqjGrUO9Z",
  server: false

config :weather_api_app, WeatherApiApp.Mailer, adapter: Swoosh.Adapters.Test
config :swoosh, :api_client, false
config :logger, level: :warning
config :phoenix, :plug_init_mode, :runtime
config :phoenix_live_view,
  enable_expensive_runtime_checks: true

config :phoenix,
  sort_verified_routes_query_params: true
