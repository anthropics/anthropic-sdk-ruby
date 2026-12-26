# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          # @see Anthropic::Resources::Beta::Organization::ClaudeTag::SlackChannels#delete
          class BetaClaudeTagDeletedSlackChannel < Anthropic::Internal::Type::BaseModel
            # @!attribute id
            #   @deprecated Use `slack_channel_id` instead. It always has the same value as `id`.
            #
            #   The removed channel's identifier.
            #
            #   @return [String]
            required :id, String

            # @!attribute slack_channel_id
            #   The removed channel's identifier, starting with `slch_`.
            #
            #   @return [String]
            required :slack_channel_id, String

            # @!attribute type
            #
            #   @return [Symbol, :slack_channel_deleted]
            required :type, const: :slack_channel_deleted

            # @!method initialize(id:, slack_channel_id:, type: :slack_channel_deleted)
            #   Confirms that a Slack channel was removed from Claude Tag.
            #
            #   @param id [String] The removed channel's identifier.
            #
            #   @param slack_channel_id [String] The removed channel's identifier, starting with `slch_`.
            #
            #   @param type [Symbol, :slack_channel_deleted]
          end
        end
      end
    end
  end
end
