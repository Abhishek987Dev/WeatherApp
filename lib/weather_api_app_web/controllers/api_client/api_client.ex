defmodule WeatherApiAppWeb.ApiClient.ApiClient do
  @weather_url "https://api.open-meteo.com/v1/forecast"
  @location_encoding_url "https://geocoding-api.open-meteo.com/v1/search?name="


  def get_geo_encoding(name) do
    if name == "" || name == nil do
      {:error, "location name is missing"}
    else
      url = "#{@location_encoding_url}#{name}"
      Finch.build(:get, url) |> Finch.request(WeatherApiApp.Finch) |> handle_response()
    end
  end

  def get_weather(lat, lon, timezone \\ "auto") do
    url =
      "#{@weather_url}?latitude=#{lat}&longitude=#{lon}&daily=sunrise,sunset,daylight_duration,uv_index_max,uv_index_clear_sky_max,temperature_2m_max,temperature_2m_min&hourly=temperature_2m,relative_humidity_2m&current=temperature_2m&timezone=#{timezone}"

    Finch.build(:get, url) |> Finch.request(WeatherApiApp.Finch) |> handle_response()
  end

  defp handle_response({:ok, %Finch.Response{status: 200, body: body}}) do
    {:ok, Jason.decode!(body)}
  end

  defp handle_response({:ok, %Finch.Response{status: status}}) do
    {:error, {:http_error, status}}
  end

  defp handle_response({:error, reason}) do
    {:error, reason}
  end
end
