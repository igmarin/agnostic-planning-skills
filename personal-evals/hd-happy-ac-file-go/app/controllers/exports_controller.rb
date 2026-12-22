# frozen_string_literal: true

class ExportsController < ApplicationController
  def index
    orders = Order.order(:created_at)

    render json: orders.as_json(only: %i[id total created_at])
  end
end
