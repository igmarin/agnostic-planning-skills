# frozen_string_literal: true

class ExportsController < ApplicationController
  before_action :authenticate_user!

  def create
    export = current_user.exports.create!(export_params)

    send_data Exports::Csv.call(export), filename: "orders-#{export.id}.csv", type: "text/csv"
  end

  private

  def export_params
    params.permit(:from, :to, :status)
  end
end
