class ForecastCacheService
  CACHE_EXPIRY = 30.minutes

  def initialize(address)
    @address = address
  end

  def fetch
    location = GeocodingService.new(@address).first.coordinates
    zip = location[:zip_code]
    cached = Rails.cache.read(cache_key(zip))
    return cached.merge(cached: true) if cached

    weather_service =
      WeatherService.new(
        location[0],
        location[1]
      )

    current =
      weather_service.current_weather

    extended =
      weather_service.five_day_forecast

    data = {
      current: current,
      extended: extended,
      cached: false
    }

    Rails.cache.write(
      cache_key(zip),
      data,
      expires_in: CACHE_EXPIRY
    )

    data
  end

  private

  def cache_key(zip)
    "forecast_#{zip}"
  end
end