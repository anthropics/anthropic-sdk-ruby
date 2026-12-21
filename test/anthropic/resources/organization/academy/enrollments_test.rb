# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Organization::Academy::EnrollmentsTest < Anthropic::Test::ResourceTest
  def test_list
    response = @anthropic.organization.academy.enrollments.list

    assert_pattern do
      response => Anthropic::Internal::PageCursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Anthropic::Organization::Academy::AcademyEnrollment
    end

    assert_pattern do
      row => {
        id: String,
        actor: Anthropic::Organization::Academy::AcademyEnrollmentUserActor,
        badge_issued_at: Time | nil,
        course_id: String,
        course_title: String | nil,
        created_at: Time,
        status: Anthropic::Organization::Academy::AcademyEnrollmentStatus,
        type: Symbol,
        updated_at: Time
      }
    end
  end
end
