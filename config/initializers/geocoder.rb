Geocoder.configure(
  lookup: :nominatim,
  timeout: 10,
  http_headers: {
    "User-Agent" => "weather_forecast_hub"
  }
)