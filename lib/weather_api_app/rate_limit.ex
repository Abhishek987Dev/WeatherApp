defmodule WeatherApiApp.RateLimit do
  use Hammer, backend: Hammer.Redis
end
