# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Exports", type: :request do
  let(:user) { create(:user) }

  before { sign_in user }

  describe "POST /exports" do
    it "returns a CSV (AC1)" do
      post "/exports"

      expect(response.media_type).to eq("text/csv")
    end

    it "filters rows by date range (AC2)" do
      create(:order, number: "IN", created_at: Time.zone.parse("2026-03-10"))
      create(:order, number: "OUT", created_at: Time.zone.parse("2026-02-01"))

      post "/exports", params: { from: "2026-03-01", to: "2026-03-31" }

      expect(response.body).to include("IN")
      expect(response.body).not_to include("OUT")
    end

    it "filters rows by status (AC3)" do
      create(:order, number: "PAID", status: :paid)
      create(:order, number: "PENDING", status: :pending)

      post "/exports", params: { status: "paid" }

      expect(response.body).to include("PAID")
      expect(response.body).not_to include("PENDING")
    end
  end
end
