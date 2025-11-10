# frozen_string_literal: true

class Comment < ApplicationRecord
  belongs_to :task
  belongs_to :user

  rhino_owner :task
  rhino_references [ :task, :user ]

  validates :content, presence: true, length: { minimum: 1 }
end
