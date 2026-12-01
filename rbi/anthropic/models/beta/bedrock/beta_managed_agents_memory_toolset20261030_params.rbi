# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsMemoryToolset20261030Params < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolset20261030Params,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :type

          # Per-tool configuration overrides. Null is treated as an empty array.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams
                ]
              )
            )
          end
          attr_accessor :configs

          # Default configuration applied to all tools in this set. Defaults: `enabled`
          # true, `permission_policy` `always_allow`.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::BetaManagedAgentsAgentToolsetDefaultConfigParams
              )
            )
          end
          attr_reader :default_config

          sig do
            params(
              default_config:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsAgentToolsetDefaultConfigParams::OrHash
                )
            ).void
          end
          attr_writer :default_config

          # Gives an agent the memory tools, through which it reads and writes the memory
          # stores attached to its session. An entry with `type` alone enables every memory
          # tool with `always_allow`.
          #
          # A thread is offered a memory tool only if its own agent's entry enables it and
          # the session has a `memory_store` resource. A writing tool also needs a store
          # attached `read_write`.
          sig do
            params(
              configs:
                T.nilable(
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams::OrHash
                  ]
                ),
              default_config:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsAgentToolsetDefaultConfigParams::OrHash
                ),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Per-tool configuration overrides. Null is treated as an empty array.
            configs: nil,
            # Default configuration applied to all tools in this set. Defaults: `enabled`
            # true, `permission_policy` `always_allow`.
            default_config: nil,
            type: :memory_toolset_20261030
          )
          end

          sig do
            override.returns(
              {
                type: Symbol,
                configs:
                  T.nilable(
                    T::Array[
                      Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams
                    ]
                  ),
                default_config:
                  T.nilable(
                    Anthropic::Beta::BetaManagedAgentsAgentToolsetDefaultConfigParams
                  )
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
