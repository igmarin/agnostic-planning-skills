# frozen_string_literal: true

module Admin
  class OrdersController < ApplicationController
    before_action :authenticate_user!

    def index
      @orders = Orders::Query.call(params.permit(:status, :page))
    end
  end
end
