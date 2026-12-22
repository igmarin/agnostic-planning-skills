# frozen_string_literal: true

module Payments
  # Refunds a captured payment through the gateway.
  class Refund
    def self.call(payment:, amount_cents:)
      new(payment:, amount_cents:).call
    end

    def initialize(payment:, amount_cents:)
      @payment = payment
      @amount_cents = amount_cents
    end

    def call
      return { success: false, response: { error: "amount exceeds captured total" } } if amount_cents > payment.captured_cents

      refund = Gateway.refund(payment.gateway_id, amount_cents)
      payment.refunds.create!(gateway_id: refund.id, amount_cents:)
      { success: true, response: { refund_id: refund.id } }
    rescue Gateway::Error => e
      { success: false, response: { error: e.message } }
    end

    private

    attr_reader :payment, :amount_cents
  end
end
