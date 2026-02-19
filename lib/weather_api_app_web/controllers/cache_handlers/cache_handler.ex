defmodule WeatherApiAppWeb.CacheHandlers.CacheHandler do
  @cache_key :weather_api_response
  def set_cache_response(data, exp \\ "1800") do
    if data == "" || data == nil do
      {:error, false}
    else
      case Redix.command(:redix, ["SETEX", @cache_key, exp, Jason.encode!(data)]) do
        {:ok, _} -> {:ok, true}
        {:error, reason} -> {:error, reason}
      end
    end
  end


  def read_cache_response() do
    case Redix.command(:redix, ["GET", @cache_key]) do
      {:ok, nil} ->
        {:ok, false, nil}
      {:ok, data} ->
        {:ok, true, Jason.decode!(data)}
      {:error, reason} ->
        {:error, false, reason}
    end
  end

end
