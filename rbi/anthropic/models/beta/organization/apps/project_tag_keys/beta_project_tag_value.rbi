# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          module ProjectTagKeys
            class BetaProjectTagValue < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::Apps::ProjectTagKeys::BetaProjectTagValue,
                    Anthropic::Internal::AnyHash
                  )
                end

              # RFC 3339 datetime at which the value was archived, or `null` while it is active.
              sig { returns(T.nilable(Time)) }
              attr_accessor :archived_at

              # RFC 3339 datetime at which the tag key first had this value, whether it was
              # added to the list or set on a project.
              sig { returns(Time) }
              attr_accessor :created_at

              # ID of the tag key the value belongs to (prefixed `tkey_`).
              sig { returns(String) }
              attr_accessor :project_tag_key_id

              # Object type. Always `project_tag_value`.
              sig { returns(Symbol) }
              attr_accessor :type

              # The value's text. Unique within its tag key and matched exactly, including
              # letter case.
              sig { returns(String) }
              attr_accessor :value

              # One of a tag key's listed values.
              sig do
                params(
                  archived_at: T.nilable(Time),
                  created_at: Time,
                  project_tag_key_id: String,
                  value: String,
                  type: Symbol
                ).returns(T.attached_class)
              end
              def self.new(
                # RFC 3339 datetime at which the value was archived, or `null` while it is active.
                archived_at:,
                # RFC 3339 datetime at which the tag key first had this value, whether it was
                # added to the list or set on a project.
                created_at:,
                # ID of the tag key the value belongs to (prefixed `tkey_`).
                project_tag_key_id:,
                # The value's text. Unique within its tag key and matched exactly, including
                # letter case.
                value:,
                # Object type. Always `project_tag_value`.
                type: :project_tag_value
              )
              end

              sig do
                override.returns(
                  {
                    archived_at: T.nilable(Time),
                    created_at: Time,
                    project_tag_key_id: String,
                    type: Symbol,
                    value: String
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
