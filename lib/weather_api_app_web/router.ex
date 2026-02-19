defmodule WeatherApiAppWeb.Router do
  use WeatherApiAppWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
    plug WeatherApiAppWeb.Plugs.RateLimiter
  end


  scope "/api", WeatherApiAppWeb do
    pipe_through :api
    get "/health", HealthController, :health
    get "/get-weather", WeatherController, :get_weather_details
    get "/get-location-coordinate", WeatherController, :get_location_geoencoding
  end

end
