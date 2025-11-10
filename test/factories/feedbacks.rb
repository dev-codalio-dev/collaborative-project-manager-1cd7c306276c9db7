# frozen_string_literal: true

FactoryBot.define do
  factory :feedback do
    feedback_type { "MyString" }
    content { "MyText" }
    user { nil }
    organization { nil }
  end
end
