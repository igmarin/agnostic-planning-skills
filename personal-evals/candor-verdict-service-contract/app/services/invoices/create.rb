# frozen_string_literal: true

module Invoices
  # Creates an invoice for a paid order.
  class Create
    def self.call(order:)
      new(order:).call
    end

    def initialize(order:)
      @order = order
    end

    def call
      return { success: false, response: { error: "order not paid" } } unless order.paid?

      invoice = order.create_invoice!(total_cents: order.total_cents)
      { success: true, response: { invoice: invoice } }
    end

    private

    attr_reader :order
  end
end
