# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockModelConfigParams < Anthropic::Internal::Type::BaseModel
          # @!attribute id
          #   The inference profile ID of the model, such as `us.anthropic.claude-sonnet-5-5`.
          #
          #   @return [String]
          required :id, String

          # @!attribute effort
          #   How hard Claude works on each inference call. Accepts a bare level string
          #   (`"high"`) or `{"type": "high"}`. When omitted, the model's default level
          #   applies, if the model has one. An agent update that omits it and sends the
          #   stored model ID keeps the stored level, if the model still accepts that level.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel, Anthropic::Models::Beta::BetaManagedAgentsEffortLow, Anthropic::Models::Beta::BetaManagedAgentsEffortMedium, Anthropic::Models::Beta::BetaManagedAgentsEffortHigh, Anthropic::Models::Beta::BetaManagedAgentsEffortXhigh, Anthropic::Models::Beta::BetaManagedAgentsEffortMax, nil]
          optional :effort,
                   union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort },
                   nil?: true

          # @!method initialize(id:, effort: nil)
          #   An object that defines additional configuration control over model use
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams}
          #   for more details.
          #
          #   @param id [String] The inference profile ID of the model, such as `us.anthropic.claude-sonnet-5-5`.
          #
          #   @param effort [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel, Anthropic::Models::Beta::BetaManagedAgentsEffortLow, Anthropic::Models::Beta::BetaManagedAgentsEffortMedium, Anthropic::Models::Beta::BetaManagedAgentsEffortHigh, Anthropic::Models::Beta::BetaManagedAgentsEffortXhigh, Anthropic::Models::Beta::BetaManagedAgentsEffortMax, nil] How hard Claude works on each inference call. Accepts a bare level string (

          # How hard Claude works on each inference call. Accepts a bare level string
          # (`"high"`) or `{"type": "high"}`. When omitted, the model's default level
          # applies, if the model has one. An agent update that omits it and sends the
          # stored model ID keeps the stored level, if the model still accepts that level.
          #
          # @see Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams#effort
          module Effort
            extend Anthropic::Internal::Type::Union

            # How hard Claude works on each turn. Higher levels favor reasoning depth over latency. Not all models accept every level; invalid combinations are rejected at create time.
            variant enum: -> {
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel
            }

            # Low effort. Favors latency over reasoning depth.
            variant -> { Anthropic::Beta::BetaManagedAgentsEffortLow }

            # Medium effort. Balances latency and reasoning depth.
            variant -> { Anthropic::Beta::BetaManagedAgentsEffortMedium }

            # High effort. Favors reasoning depth.
            variant -> { Anthropic::Beta::BetaManagedAgentsEffortHigh }

            # Extra-high effort. Not all models accept this level.
            variant -> { Anthropic::Beta::BetaManagedAgentsEffortXhigh }

            # Maximum effort. Favors reasoning depth over latency.
            variant -> { Anthropic::Beta::BetaManagedAgentsEffortMax }

            # How hard Claude works on each turn. Higher levels favor reasoning depth over
            # latency. Not all models accept every level; invalid combinations are rejected at
            # create time.
            module BetaManagedAgentsEffortLevel
              extend Anthropic::Internal::Type::Enum

              # Low effort. Favors latency over reasoning depth.
              LOW = :low

              # Medium effort. Balances latency and reasoning depth.
              MEDIUM = :medium

              # High effort. Favors reasoning depth.
              HIGH = :high

              # Extra-high effort. Not all models accept this level.
              XHIGH = :xhigh

              # Maximum effort. Favors reasoning depth over latency.
              MAX = :max

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel, Anthropic::Models::Beta::BetaManagedAgentsEffortLow, Anthropic::Models::Beta::BetaManagedAgentsEffortMedium, Anthropic::Models::Beta::BetaManagedAgentsEffortHigh, Anthropic::Models::Beta::BetaManagedAgentsEffortXhigh, Anthropic::Models::Beta::BetaManagedAgentsEffortMax)]
          end
        end
      end
    end
  end
end
