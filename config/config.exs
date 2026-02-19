import Config

config :weather_api_app,
  generators: [timestamp_type: :utc_datetime]

config :weather_api_app, WeatherApiAppWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [json: WeatherApiAppWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: WeatherApiApp.PubSub

config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

config :phoenix, :json_library, Jason


import_config "#{config_env()}.exs"
