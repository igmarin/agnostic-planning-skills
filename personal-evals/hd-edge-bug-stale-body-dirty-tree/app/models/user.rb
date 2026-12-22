# frozen_string_literal: true

class User < ApplicationRecord
  has_many :orders, dependent: :restrict_with_error

  validates :email, presence: true, uniqueness: { case_sensitive: false }

  # WIP (uncommitted): display name for the account page.
  def display_name
    [first_name, last_name].compact_blank.join(" ").presence || email
  end
end
