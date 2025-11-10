# frozen_string_literal: true

class Project < ApplicationRecord
  belongs_to :organization
  belongs_to :creator, class_name: "User"
  has_many :tasks, dependent: :destroy
  has_many :project_collaborators, dependent: :destroy
  has_many :collaborators, through: :project_collaborators, source: :user

  rhino_owner :organization
  rhino_references [ :organization, :creator ]

  validates :name, presence: true
  validates :description, presence: true
end
