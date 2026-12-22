# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Exports", type: :request do
  describe "GET /exports" do
    it "returns every order" do
      Order.create!(total: 10, created_at: Time.zone.parse("2026-03-01 10:00"))
      Order.create!(total: 20, created_at: Time.zone.parse("2026-03-10 10:00"))

      get "/exports"

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body.size).to eq(2)
    end
  end
end
