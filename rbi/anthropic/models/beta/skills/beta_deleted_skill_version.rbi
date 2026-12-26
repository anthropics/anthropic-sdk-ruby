# typed: strong

module Anthropic
  module Models
    module Beta
      module Skills
        class BetaDeletedSkillVersion < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Skills::BetaDeletedSkillVersion,
                Anthropic::Internal::AnyHash
              )
            end

          # @deprecated Use `skill_version_id` instead; `id` always has the same value.
          #
          # Unique identifier for this Skill Version. The id addresses the version in paths
          # and pins it in references.
          sig { returns(String) }
          attr_accessor :id

          # ID of the deleted Skill Version.
          sig { returns(String) }
          attr_accessor :skill_version_id

          # Deleted object type.
          #
          # For Skill Versions, this is always `"skill_version_deleted"`.
          sig { returns(Symbol) }
          attr_accessor :type

          sig do
            params(id: String, skill_version_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # Unique identifier for this Skill Version. The id addresses the version in paths
            # and pins it in references.
            id:,
            # ID of the deleted Skill Version.
            skill_version_id:,
            # Deleted object type.
            #
            # For Skill Versions, this is always `"skill_version_deleted"`.
            type: :skill_version_deleted
          )
          end

          sig do
            override.returns(
              { id: String, skill_version_id: String, type: Symbol }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
