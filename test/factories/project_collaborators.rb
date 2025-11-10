# frozen_string_literal: true

FactoryBot.define do
  factory :project_collaborator do
    project { nil }
    user { nil }
  end
end
