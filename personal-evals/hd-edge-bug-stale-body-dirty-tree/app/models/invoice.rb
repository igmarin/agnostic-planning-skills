# frozen_string_literal: true

class Invoice < ApplicationRecord
  belongs_to :order

  def due_on
    created_at.to_date + 30
  end
end
