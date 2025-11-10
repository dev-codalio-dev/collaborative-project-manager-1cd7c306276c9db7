# frozen_string_literal: true

FactoryBot.define do
  factory :task do
    title { "MyString" }
    description { "MyText" }
    due_date { "2025-11-10 22:24:55" }
    priority { "MyString" }
    status { "MyString" }
    completed_at { "2025-11-10 22:24:55" }
    project { nil }
    assignee { nil }
  end
end
