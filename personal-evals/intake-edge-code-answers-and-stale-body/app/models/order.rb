# frozen_string_literal: true

class Order < ApplicationRecord
  belongs_to :customer

  enum :status, { pending: 0, paid: 1, shipped: 2 }

  validates :total, numericality: { greater_than_or_equal_to: 0 }
end
