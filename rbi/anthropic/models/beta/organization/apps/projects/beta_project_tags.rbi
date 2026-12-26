# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          module Projects
            class BetaProjectTags < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::Apps::Projects::BetaProjectTags,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The project's ID. Treat it as an opaque string.
              sig { returns(String) }
              attr_accessor :claude_project_id

              # The project's tags. Each name is a tag key's `key`, and each value is the
              # project's value for that key. Archived keys are included. A key with no value is
              # absent, and the object is empty when the project has no tags.
              sig { returns(T::Hash[Symbol, String]) }
              attr_accessor :tags

              # Object type. Always `project_tags`.
              sig { returns(Symbol) }
              attr_accessor :type

              # A project's tags.
              sig do
                params(
                  claude_project_id: String,
                  tags: T::Hash[Symbol, String],
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # The project's ID. Treat it as an opaque string.
                claude_project_id:,
                # The project's tags. Each name is a tag key's `key`, and each value is the
                # project's value for that key. Archived keys are included. A key with no value is
                # absent, and the object is empty when the project has no tags.
                tags:,
                # Object type. Always `project_tags`.
                type: :project_tags
              )
              end

              sig do
                override.returns(
                  {
                    claude_project_id: String,
                    tags: T::Hash[Symbol, String],
                    type: Symbol
                  }
                )
              end
              def to_hash
              end
            end
          end
        end
      end
    end
  end
end
