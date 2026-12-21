# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Admin::Orders", type: :request do
  let(:admin) { create(:user, admin: true) }

  describe "GET /admin/orders" do
    it "lists orders for a signed-in user" do
      sign_in admin
      create(:order, number: "A-1")

      get admin_orders_path

      expect(response.body).to include("A-1")
    end
  end
end
