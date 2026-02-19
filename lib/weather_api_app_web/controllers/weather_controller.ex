defmodule WeatherApiAppWeb.WeatherController do
  use WeatherApiAppWeb, :controller
  alias WeatherApiAppWeb.CacheHandlers.CacheHandler

  defp get_geoencoding_via_name(location_name) do
    if location_name == "" || location_name == nil do
      {:error,
       %{
         status: false,
         error: "location name is missing"
       }}
    else
      case WeatherApiAppWeb.ApiClient.ApiClient.get_geo_encoding(location_name) do
        {:ok, data} ->
          {:ok,
           %{
             status: true,
             data: data
           }}

        {:error, reason} ->
          {:error,
           %{
             status: false,
             error: reason
           }}
      end
    end
  end

  def get_location_geoencoding(conn, %{"name" => location_name}) do
    case get_geoencoding_via_name(location_name) do
      {:ok, data} ->
        json(conn, data)

      {:error, data} ->
        conn |> put_status(:internal_server_error) |> json(data)
    end
  end

  def get_weather_details(conn, %{
        "longitude" => longitude,
        "latitude" => latitude
      }) do
    case CacheHandler.read_cache_response() do
      {:ok, status, value} ->
        if status == false do
          call_weather_client(conn, longitude, latitude)
        else
          json(conn, %{status: true, data: value})
        end

      {:error, _, _} ->
        call_weather_client(conn, longitude, latitude)
    end
  end

  defp call_weather_client(conn, long, lat) do
    case WeatherApiAppWeb.ApiClient.ApiClient.get_weather(lat, long) do
      {:ok, data} ->
        parse_success_response(conn, data)

      {:error, reason} ->
        parse_error_response(conn, reason)
    end
  end

  defp parse_success_response(conn, data) do
    case CacheHandler.set_cache_response(data) do
      {:ok, _} ->
        json(conn, %{status: true, data: data})

      {:error, _} ->
        json(conn, %{status: false, data: "internal server error"})
    end
  end

  defp parse_error_response(conn, reason) do
    conn
    |> put_status(:internal_server_error)
    |> json(%{status: false, message: reason})
  end
end
