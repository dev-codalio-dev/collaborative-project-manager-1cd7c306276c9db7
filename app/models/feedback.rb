# frozen_string_literal: true

class Feedback < ApplicationRecord
  belongs_to :user
  belongs_to :organization

  rhino_owner :organization
  rhino_references [ :user, :organization ]

  validates :feedback_type, presence: true
  validates :content, presence: true
end
