# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          class BetaClaudeTagDeletedSlackChannel < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::ClaudeTag::BetaClaudeTagDeletedSlackChannel,
                  Anthropic::Internal::AnyHash
                )
              end

            # @deprecated Use `slack_channel_id` instead. It always has the same value as `id`.
            #
            # The removed channel's identifier.
            sig { returns(String) }
            attr_accessor :id

            # The removed channel's identifier, starting with `slch_`.
            sig { returns(String) }
            attr_accessor :slack_channel_id

            sig { returns(Symbol) }
            attr_accessor :type

            # Confirms that a Slack channel was removed from Claude Tag.
            sig do
              params(
                id: String,
                slack_channel_id: String,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The removed channel's identifier.
              id:,
              # The removed channel's identifier, starting with `slch_`.
              slack_channel_id:,
              type: :slack_channel_deleted
            )
            end

            sig do
              override.returns(
                { id: String, slack_channel_id: String, type: Symbol }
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
