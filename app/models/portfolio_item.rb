# frozen_string_literal: true

class PortfolioItem < ApplicationRecord
  # Allow ActiveAdmin/Ransack to search on a curated subset of columns.
  def self.ransackable_attributes(_auth_object = nil)
    %w[
      URL
      category
      client
      created_at
      description
      id
      id_value
      image
      language
      name
      updated_at
    ]
  end
end
