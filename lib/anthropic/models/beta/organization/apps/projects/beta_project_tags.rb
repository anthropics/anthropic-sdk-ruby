# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          module Projects
            # @see Anthropic::Resources::Beta::Organization::Apps::Projects::Tags#retrieve
            class BetaProjectTags < Anthropic::Internal::Type::BaseModel
              # @!attribute claude_project_id
              #   The project's ID. Treat it as an opaque string.
              #
              #   @return [String]
              required :claude_project_id, String

              # @!attribute tags
              #   The project's tags. Each name is a tag key's `key`, and each value is the
              #   project's value for that key. Archived keys are included. A key with no value is
              #   absent, and the object is empty when the project has no tags.
              #
              #   @return [Hash{Symbol=>String}]
              required :tags, Anthropic::Internal::Type::HashOf[String]

              # @!attribute type
              #   Object type. Always `project_tags`.
              #
              #   @return [Symbol, :project_tags]
              required :type, const: :project_tags

              # @!method initialize(claude_project_id:, tags:, type: :project_tags)
              #   A project's tags.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::Apps::Projects::BetaProjectTags} for
              #   more details.
              #
              #   @param claude_project_id [String] The project's ID. Treat it as an opaque string.
              #
              #   @param tags [Hash{Symbol=>String}] The project's tags. Each name is a tag key's `key`, and each value is the projec
              #
              #   @param type [Symbol, :project_tags] Object type. Always `project_tags`.
            end
          end
        end
      end
    end
  end
end
