# frozen_string_literal: true

module Orders
  # Filters orders for the admin list.
  class Query
    def self.call(params, scope: Order.all)
      new(params, scope:).call
    end

    def initialize(params, scope:)
      @params = params
      @scope = scope
    end

    def call
      result = scope.order(created_at: :desc)
      result = result.where(status: params[:status]) if params[:status].present?
      result
    end

    private

    attr_reader :params, :scope
  end
end
