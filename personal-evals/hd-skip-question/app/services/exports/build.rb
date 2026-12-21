# frozen_string_literal: true

module Exports
  # Builds the rows for an orders export over a date range.
  class Build
    def self.call(range:, scope: Order.all)
      new(range:, scope:).call
    end

    def initialize(range:, scope:)
      @range = range
      @scope = scope
    end

    def call
      return if range.none?

      rows = scope.where(created_at: range).order(:created_at).map do |order|
        [order.id, order.total, order.created_at.to_date]
      end
      { success: true, response: { rows: rows } }
    end

    private

    attr_reader :range, :scope
  end
end
