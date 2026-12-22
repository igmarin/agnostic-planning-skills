# frozen_string_literal: true

# Sets a slug on every user that has none. Safe to rerun.
class BackfillUserSlugsJob < ApplicationJob
  queue_as :low

  def perform
    # TODO: loop over users and call assign_slug for each one.
  end

  private

  def assign_slug(user)
    return if user.slug.present?

    user.update_columns(slug: user.name.parameterize)
  end
end
