# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        # An entry in a multiagent roster: an agent ID string, a versioned agent
        # reference, or `self`.
        module BetaManagedAgentsBedrockMultiagentRosterEntryParams
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::BetaManagedAgentsAgentParams,
                Anthropic::Beta::BetaManagedAgentsMultiagentSelfParams,
                String
              )
            end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMultiagentRosterEntryParams::Variants
              ]
            )
          end
          def self.variants
          end
        end
      end
    end
  end
end
