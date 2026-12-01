# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsMemoryToolset20261030 < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030,
                Anthropic::Internal::AnyHash
              )
            end

          # The entries the request sent, in its order. Empty if it sent none.
          sig do
            returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig
              ]
            )
          end
          attr_accessor :configs

          # Resolved default configuration for agent tools.
          sig do
            returns(Anthropic::Beta::BetaManagedAgentsAgentToolsetDefaultConfig)
          end
          attr_reader :default_config

          sig do
            params(
              default_config:
                Anthropic::Beta::BetaManagedAgentsAgentToolsetDefaultConfig::OrHash
            ).void
          end
          attr_writer :default_config

          sig { returns(Symbol) }
          attr_accessor :type

          # The memory toolset of an agent, with every default filled in.
          sig do
            params(
              configs:
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::OrHash
                ],
              default_config:
                Anthropic::Beta::BetaManagedAgentsAgentToolsetDefaultConfig::OrHash,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The entries the request sent, in its order. Empty if it sent none.
            configs:,
            # Resolved default configuration for agent tools.
            default_config:,
            type: :memory_toolset_20261030
          )
          end

          sig do
            override.returns(
              {
                configs:
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig
                  ],
                default_config:
                  Anthropic::Beta::BetaManagedAgentsAgentToolsetDefaultConfig,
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
