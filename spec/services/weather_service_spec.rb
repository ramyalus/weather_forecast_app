require 'rails_helper'

RSpec.describe WeatherService do
  let(:location) do
    {
      latitude: 12.9716,
      longitude: 77.5946,
      zip_code: "560001"
    }
  end

  subject { described_class.new(location) }

  describe "#fetch" do
    it "returns weather data" do
      stub_request(:get, /openweathermap/)
        .to_return(
          status: 200,
          body: {
            main: {
              temp: 25,
              temp_max: 30,
              temp_min: 20
            },
            name: "Bangalore"
          }.to_json
        )

      result = subject.fetch

      expect(result[:temperature]).to eq(25)
    end
  end
end