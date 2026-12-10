# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          module ProjectTagKeys
            # @see Anthropic::Resources::Beta::Organization::Apps::ProjectTagKeys::Values#create
            class BetaProjectTagValue < Anthropic::Internal::Type::BaseModel
              # @!attribute archived_at
              #   RFC 3339 datetime at which the value was archived, or `null` while it is active.
              #
              #   @return [Time, nil]
              required :archived_at, Time, nil?: true

              # @!attribute created_at
              #   RFC 3339 datetime at which the tag key first had this value, whether it was
              #   added to the list or set on a project.
              #
              #   @return [Time]
              required :created_at, Time

              # @!attribute project_tag_key_id
              #   ID of the tag key the value belongs to (prefixed `tkey_`).
              #
              #   @return [String]
              required :project_tag_key_id, String

              # @!attribute type
              #   Object type. Always `project_tag_value`.
              #
              #   @return [Symbol, :project_tag_value]
              required :type, const: :project_tag_value

              # @!attribute value
              #   The value's text. Unique within its tag key and matched exactly, including
              #   letter case.
              #
              #   @return [String]
              required :value, String

              # @!method initialize(archived_at:, created_at:, project_tag_key_id:, value:, type: :project_tag_value)
              #   One of a tag key's listed values.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::Apps::ProjectTagKeys::BetaProjectTagValue}
              #   for more details.
              #
              #   @param archived_at [Time, nil] RFC 3339 datetime at which the value was archived, or `null` while it is active.
              #
              #   @param created_at [Time] RFC 3339 datetime at which the tag key first had this value, whether it was adde
              #
              #   @param project_tag_key_id [String] ID of the tag key the value belongs to (prefixed `tkey_`).
              #
              #   @param value [String] The value's text. Unique within its tag key and matched exactly, including lette
              #
              #   @param type [Symbol, :project_tag_value] Object type. Always `project_tag_value`.
            end
          end
        end
      end
    end
  end
end
