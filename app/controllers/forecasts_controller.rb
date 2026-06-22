class ForecastsController < ApplicationController

  def index
    redirect_to root_path
  end

  def new
  end

  def create
    @address = params[:address]

    geocoding_service = GeocodingService.new(@address)
    location = geocoding_service.fetch

    unless location
      flash[:alert] = "Address not found"
      return redirect_to root_path
    end

    weather_service = WeatherService.new(
      location[:latitude],
      location[:longitude]
    )

    @forecast = ForecastPresenter.new(
      current: weather_service.current_weather,
      extended: weather_service.five_day_forecast
    )

     render :show, formats: [:html]
  end
end