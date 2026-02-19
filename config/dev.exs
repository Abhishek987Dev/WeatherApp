import Config

config :weather_api_app, WeatherApiAppWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  secret_key_base: "suCg/JR+Bezv2rh4xrkNmJ3Sk31F/gGwnzT4RuyYNsb8l1eExlhnGMTWYNySLxEX",
  watchers: []

config :weather_api_app, dev_routes: true
config :logger, :default_formatter, format: "[$level] $message\n"
config :phoenix, :stacktrace_depth, 20
config :phoenix, :plug_init_mode, :runtime
