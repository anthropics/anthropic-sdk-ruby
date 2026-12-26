# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # @see Anthropic::Resources::Beta::Organization::Apps::ProjectTagKeys#retrieve
          class BetaProjectTagKey < Anthropic::Internal::Type::BaseModel
            # @!attribute id
            #   ID of the tag key (prefixed `tkey_`).
            #
            #   @return [String]
            required :id, String

            # @!attribute allow_any_value
            #   Whether a project can be given a value that is not on the key's list. If `true`,
            #   it can be given any valid value except the key's archived listed values. If
            #   `false`, it can be given only the key's active listed values.
            #
            #   @return [Boolean]
            required :allow_any_value, Anthropic::Internal::Type::Boolean

            # @!attribute allow_on_chats_and_sessions
            #   Whether the tag key is also allowed on chats and sessions. Always `false` while
            #   the key is archived.
            #
            #   @return [Boolean]
            required :allow_on_chats_and_sessions, Anthropic::Internal::Type::Boolean

            # @!attribute archived_at
            #   RFC 3339 datetime at which the tag key was archived, or `null` while it is
            #   active.
            #
            #   @return [Time, nil]
            required :archived_at, Time, nil?: true

            # @!attribute created_at
            #   RFC 3339 datetime at which the tag key was created.
            #
            #   @return [Time]
            required :created_at, Time

            # @!attribute key
            #   The key's name, as it appears in a project's `tags`.
            #
            #   @return [String]
            required :key, String

            # @!attribute type
            #   Object type. Always `project_tag_key`.
            #
            #   @return [Symbol, :project_tag_key]
            required :type, const: :project_tag_key

            # @!method initialize(id:, allow_any_value:, allow_on_chats_and_sessions:, archived_at:, created_at:, key:, type: :project_tag_key)
            #   One tag key the organization defined in claude.ai.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::Apps::BetaProjectTagKey} for more
            #   details.
            #
            #   @param id [String] ID of the tag key (prefixed `tkey_`).
            #
            #   @param allow_any_value [Boolean] Whether a project can be given a value that is not on the key's list.
            #
            #   @param allow_on_chats_and_sessions [Boolean] Whether the tag key is also allowed on chats and sessions.
            #
            #   @param archived_at [Time, nil] RFC 3339 datetime at which the tag key was archived, or `null` while it is…
            #
            #   @param created_at [Time] RFC 3339 datetime at which the tag key was created.
            #
            #   @param key [String] The key's name, as it appears in a project's `tags`.
            #
            #   @param type [Symbol, :project_tag_key] Object type. Always `project_tag_key`.
          end
        end
      end
    end
  end
end
