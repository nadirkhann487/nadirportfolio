# frozen_string_literal: true

class AdminUser < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable,
         :recoverable, :rememberable, :validatable

  # Limit which attributes may be searched through Ransack/ActiveAdmin.
  def self.ransackable_attributes(_auth_object = nil)
    %w[
      created_at
      email
      id
      id_value
      remember_created_at
      reset_password_sent_at
      updated_at
    ]
  end
end
