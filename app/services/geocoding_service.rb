class GeocodingService
  def initialize(address)
    @address = address
  end

  def fetch
    result = Geocoder.search(@address).first.coordinates
    return nil unless result
    {
      latitude: result[0],
      longitude: result[1]
    }
  end
end