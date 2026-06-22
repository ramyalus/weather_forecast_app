require 'rails_helper'

RSpec.describe ForecastCacheService do
  let(:address) { "Mumbai" }

  describe "#fetch" do
    it "returns cached response" do
      Rails.cache.write(
        "forecast_400001",
        { current: {}, cached: false }
      )

      allow_any_instance_of(
        GeocodingService
      ).to receive(:coordinates).and_return(
        {
          zip_code: "400001"
        }
      )

      result =
        described_class.new(address).fetch

      expect(result[:cached]).to eq(true)
    end
  end
end