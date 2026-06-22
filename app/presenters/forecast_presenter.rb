class ForecastPresenter
  attr_reader :cached

  def initialize(data)
    @data = data
    @current = data[:current]
    @cached = data[:cached]
  end

  def temperature
    @current["main"]["temp"]
  end

  def high
    @current["main"]["temp_max"]
  end

  def low
    @current["main"]["temp_min"]
  end

  def city
    @current["name"]
  end

  def description
    @current["weather"].first["description"]
  end
end