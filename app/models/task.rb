# frozen_string_literal: true

class Task < ApplicationRecord
  belongs_to :project
  belongs_to :assignee, class_name: "User", optional: true
  has_many :comments, dependent: :destroy

  rhino_owner :project
  rhino_references [ :project, :assignee ]

  validates :title, presence: true
  validates :priority, inclusion: { in: %w[low medium high], message: "% {value} is not a valid priority" }, allow_nil: true
  validates :status, inclusion: { in: %w[new in_progress completed], message: "% {value} is not a valid status" }
end
