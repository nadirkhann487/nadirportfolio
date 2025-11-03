# frozen_string_literal: true

class Skill < ApplicationRecord
  # Allow ActiveAdmin/Ransack to search on specific Skill columns.
  def self.ransackable_attributes(_auth_object = nil)
    %w[
      created_at
      description
      id
      id_value
      logo
      title
      updated_at
    ]
  end
end
