# frozen_string_literal: true

class RefundsController < ApplicationController
  def create
    payment = Payment.find(params[:payment_id])
    result = Payments::Refund.call(payment:, amount_cents: params.require(:amount_cents).to_i)

    if result[:success]
      redirect_to payment, notice: "Refund #{result[:response][:refund_id]} issued"
    else
      redirect_to payment, alert: result[:response][:error]
    end
  end
end
