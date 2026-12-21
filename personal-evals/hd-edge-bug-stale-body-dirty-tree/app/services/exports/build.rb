# frozen_string_literal: true

require "csv"

module Exports
  # Builds the orders CSV for the export download.
  class Build
    HEADERS = %w[id email total created_at].freeze

    def self.call(scope: Order.all)
      new(scope:).call
    end

    def initialize(scope:)
      @scope = scope
    end

    def call
      CSV.generate do |csv|
        csv << HEADERS
        scope.includes(:user).each do |order|
          csv << [order.id, order.user.email, order.total, order.created_at.iso8601]
        end
      end
    end

    private

    attr_reader :scope
  end
end
