# frozen_string_literal: true

module Admin
  class OrdersController < Admin::BaseController
    def index
      @orders = Order.includes(:customer).order(created_at: :desc).page(params[:page])
    end
  end
end
