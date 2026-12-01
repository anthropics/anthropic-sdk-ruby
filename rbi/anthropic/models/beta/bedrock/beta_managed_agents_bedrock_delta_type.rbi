# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module BetaManagedAgentsBedrockDeltaType
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockDeltaType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AGENT_MESSAGE =
            T.let(
              :"agent.message",
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockDeltaType::TaggedSymbol
            )
          AGENT_THINKING =
            T.let(
              :"agent.thinking",
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockDeltaType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockDeltaType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
