# frozen_string_literal: true

require_relative "../../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::Academy::EnrollmentsTest < Anthropic::Test::ResourceTest
  def test_list
    response =
      @anthropic.beta.organization.academy.enrollments.list(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Beta::Organization::Academy::BetaAcademyEnrollment
    end

    assert_pattern do
      row => {
        id: String,
        actor: Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentUserActor,
        badge_issued_at: Time | nil,
        course_id: String,
        course_title: String | nil,
        created_at: Time,
        status: Anthropic::Beta::Organization::Academy::BetaAcademyEnrollmentStatus,
        type: Symbol,
        updated_at: Time
      }
    end
  end
end
