require 'rails_helper'

RSpec.describe ForecastsController do
  describe "POST create" do
    it "renders forecast page" do
      post :create,
           params: {
             address: "Bangalore"
           }

      expect(response).to be_successful
    end
  end
end