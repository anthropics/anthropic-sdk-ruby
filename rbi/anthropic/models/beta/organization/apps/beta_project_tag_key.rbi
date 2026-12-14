# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaProjectTagKey < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Apps::BetaProjectTagKey,
                  Anthropic::Internal::AnyHash
                )
              end

            # ID of the tag key (prefixed `tkey_`).
            sig { returns(String) }
            attr_accessor :id

            # Whether a project can be given a value that is not on the key's list. If `true`,
            # it can be given any valid value except the key's archived listed values. If
            # `false`, it can be given only the key's active listed values.
            sig { returns(T::Boolean) }
            attr_accessor :allow_any_value

            # Whether the tag key is also allowed on chats and sessions. Always `false` while
            # the key is archived.
            sig { returns(T::Boolean) }
            attr_accessor :allow_on_chats_and_sessions

            # RFC 3339 datetime at which the tag key was archived, or `null` while it is
            # active.
            sig { returns(T.nilable(Time)) }
            attr_accessor :archived_at

            # RFC 3339 datetime at which the tag key was created.
            sig { returns(Time) }
            attr_accessor :created_at

            # The key's name, as it appears in a project's `tags`.
            sig { returns(String) }
            attr_accessor :key

            # Object type. Always `project_tag_key`.
            sig { returns(Symbol) }
            attr_accessor :type

            # One tag key the organization defined in claude.ai.
            sig do
              params(
                id: String,
                allow_any_value: T::Boolean,
                allow_on_chats_and_sessions: T::Boolean,
                archived_at: T.nilable(Time),
                created_at: Time,
                key: String,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # ID of the tag key (prefixed `tkey_`).
              id:,
              # Whether a project can be given a value that is not on the key's list. If `true`,
              # it can be given any valid value except the key's archived listed values. If
              # `false`, it can be given only the key's active listed values.
              allow_any_value:,
              # Whether the tag key is also allowed on chats and sessions. Always `false` while
              # the key is archived.
              allow_on_chats_and_sessions:,
              # RFC 3339 datetime at which the tag key was archived, or `null` while it is
              # active.
              archived_at:,
              # RFC 3339 datetime at which the tag key was created.
              created_at:,
              # The key's name, as it appears in a project's `tags`.
              key:,
              # Object type. Always `project_tag_key`.
              type: :project_tag_key
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  allow_any_value: T::Boolean,
                  allow_on_chats_and_sessions: T::Boolean,
                  archived_at: T.nilable(Time),
                  created_at: Time,
                  key: String,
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
