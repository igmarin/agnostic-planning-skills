# frozen_string_literal: true

require "rails_helper"

RSpec.describe Invoice do
  describe "#due_on" do
    it "is 30 business days after creation" do
      invoice = described_class.new(created_at: Time.zone.parse("2026-03-02 09:00"))

      expect(invoice.due_on).to eq(Date.new(2026, 4, 13))
    end
  end
end
