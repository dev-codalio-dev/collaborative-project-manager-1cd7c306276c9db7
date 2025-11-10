# frozen_string_literal: true

FactoryBot.define do
  factory :project do
    name { "MyString" }
    description { "MyText" }
    organization { nil }
    creator { nil }
  end
end
