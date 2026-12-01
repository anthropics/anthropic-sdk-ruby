# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionListItemUsage < Anthropic::Internal::Type::BaseModel
          # @!attribute input_tokens
          #   Total input tokens consumed across all turns.
          #
          #   @return [Integer, nil]
          optional :input_tokens, Integer

          # @!attribute output_tokens
          #   Total output tokens generated across all turns.
          #
          #   @return [Integer, nil]
          optional :output_tokens, Integer

          # @!method initialize(input_tokens: nil, output_tokens: nil)
          #   Cumulative token usage for a `session` in the list of sessions on Amazon
          #   Bedrock: the input and output token counts only. Retrieve the session to read
          #   the other counts.
          #
          #   @param input_tokens [Integer] Total input tokens consumed across all turns.
          #
          #   @param output_tokens [Integer] Total output tokens generated across all turns.
        end
      end
    end
  end
end
