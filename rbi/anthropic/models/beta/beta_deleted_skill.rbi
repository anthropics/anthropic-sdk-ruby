# typed: strong

module Anthropic
  module Models
    BetaDeletedSkill = Beta::BetaDeletedSkill

    module Beta
      class BetaDeletedSkill < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaDeletedSkill,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use `skill_id` instead; `id` always has the same value.
        #
        # Unique identifier for the skill.
        #
        # The format and length of IDs may change over time.
        sig { returns(String) }
        attr_accessor :id

        # ID of the deleted Skill.
        sig { returns(String) }
        attr_accessor :skill_id

        # Deleted object type.
        #
        # For Skills, this is always `"skill_deleted"`.
        sig { returns(Symbol) }
        attr_accessor :type

        sig do
          params(id: String, skill_id: String, type: Symbol).returns(
            T.attached_class
          )
        end
        def self.new(
          # Unique identifier for the skill.
          #
          # The format and length of IDs may change over time.
          id:,
          # ID of the deleted Skill.
          skill_id:,
          # Deleted object type.
          #
          # For Skills, this is always `"skill_deleted"`.
          type: :skill_deleted
        )
        end

        sig { override.returns({ id: String, skill_id: String, type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
