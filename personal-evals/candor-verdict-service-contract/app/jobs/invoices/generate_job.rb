# frozen_string_literal: true

module Invoices
  class GenerateJob < ApplicationJob
    queue_as :default

    def perform(order_id)
      result = Invoices::Create.call(order: Order.find(order_id))
      Rails.logger.warn("invoice not created: #{result[:response][:error]}") unless result[:success]
    end
  end
end
