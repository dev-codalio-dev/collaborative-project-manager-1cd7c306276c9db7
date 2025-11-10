# frozen_string_literal: true

class ProjectCollaborator < ApplicationRecord
  belongs_to :project
  belongs_to :user

  rhino_owner :project
  rhino_references [ :project, :user ]

  validates :project_id, uniqueness: { scope: :user_id, message: "This user is already a collaborator on this project." }
end
