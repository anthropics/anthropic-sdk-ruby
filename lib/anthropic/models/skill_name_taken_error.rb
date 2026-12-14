# frozen_string_literal: true

module Anthropic
  module Models
    # One of the Plugin's skills has the name of an organization skill that this API
    # does not list. `skill_name` is that name.
    class SkillNameTakenError < Anthropic::Errors::ConflictError
      # @!method error_code
      #   @return [Symbol, :skill_name_taken]

      # @return [Anthropic::Models::SkillNameTakenErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::SkillNameTakenErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
