# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Admin::Orders", type: :request do
  let(:admin) { create(:user, :admin) }

  before { sign_in admin }

  describe "GET /admin/orders" do
    it "lists orders newest first" do
      older = create(:order, created_at: 2.days.ago)
      newer = create(:order, created_at: 1.day.ago)

      get admin_orders_path

      expect(response.body.index(newer.number)).to be < response.body.index(older.number)
    end
  end
end
