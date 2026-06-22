require 'rails_helper'

RSpec.describe "Forecasts", type: :request do
  describe "POST /forecasts" do
    it "returns success" do
      allow_any_instance_of(
        ForecastCacheService
      ).to receive(:fetch).and_return(
        {
          current: {
            "main" => {
              "temp" => 25,
              "temp_max" => 30,
              "temp_min" => 20
            },
            "name" => "Mumbai",
            "weather" => [
              { "description" => "clear sky" }
            ]
          },
          cached: false
        }
      )

      post forecasts_path,
           params: {
             address: "Mumbai"
           }

      expect(response).to have_http_status(:ok)
    end
  end
end