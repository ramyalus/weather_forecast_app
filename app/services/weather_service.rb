class WeatherService
  include HTTParty

  BASE_URL = "https://api.openweathermap.org/data/2.5"

  def initialize(lat, lon)
    @lat = lat
    @lon = lon
  end

  def current_weather
    response = self.class.get(
      "#{BASE_URL}/weather",
      query: {
        lat: @lat,
        lon: @lon,
        units: "metric",
        appid: ENV["OPEN_WEATHER_API_KEY"]
      }
    )

    JSON.parse(response.body)
  end

  def five_day_forecast
    response = self.class.get(
      "#{BASE_URL}/forecast",
      query: {
        lat: @lat,
        lon: @lon,
        units: "metric",
        appid: ENV["OPEN_WEATHER_API_KEY"]
      }
    )

    JSON.parse(response.body)
  end
end