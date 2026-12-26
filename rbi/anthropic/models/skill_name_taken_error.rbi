# typed: strong

module Anthropic
  module Models
    # One of the Plugin's skills has the name of an organization skill that this API
    # does not list. `skill_name` is that name.
    class SkillNameTakenError < Anthropic::Errors::ConflictError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::SkillNameTakenErrorDetails) }
      def details
      end
    end
  end
end
