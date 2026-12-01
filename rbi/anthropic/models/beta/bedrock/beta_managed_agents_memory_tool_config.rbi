# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsMemoryToolConfig < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(T::Boolean) }
          attr_accessor :enabled

          # Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read.
          # `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::TaggedSymbol
            )
          end
          attr_accessor :name

          # Permission policy for tool execution.
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::PermissionPolicy::Variants
            )
          end
          attr_accessor :permission_policy

          # The same value as `name`.
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::TaggedSymbol
            )
          end
          attr_accessor :type

          # Configuration for a specific memory tool, with every default filled in.
          sig do
            params(
              enabled: T::Boolean,
              name:
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::OrSymbol,
              permission_policy:
                T.any(
                  Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy::OrHash,
                  Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy::OrHash,
                  Anthropic::Beta::BetaManagedAgentsAutoPolicy::OrHash
                ),
              type:
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            enabled:,
            # Memory tool identifier. `memory_list`, `memory_read` and `memory_search` read.
            # `memory_write`, `memory_str_replace`, `memory_append` and `memory_delete` write.
            name:,
            # Permission policy for tool execution.
            permission_policy:,
            # The same value as `name`.
            type:
          )
          end

          sig do
            override.returns(
              {
                enabled: T::Boolean,
                name:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::TaggedSymbol,
                permission_policy:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::PermissionPolicy::Variants,
                type:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # Permission policy for tool execution.
          module PermissionPolicy
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy,
                  Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy,
                  Anthropic::Beta::BetaManagedAgentsAutoPolicy
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::PermissionPolicy::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ALWAYS_ALLOW =
                T.let(
                  :always_allow,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::PermissionPolicy::Type::TaggedSymbol
                )
              ALWAYS_ASK =
                T.let(
                  :always_ask,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::PermissionPolicy::Type::TaggedSymbol
                )
              AUTO =
                T.let(
                  :auto,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::PermissionPolicy::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::PermissionPolicy::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::PermissionPolicy::Variants
                ]
              )
            end
            def self.variants
            end

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            sig do
              params(
                type:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::PermissionPolicy::Type::OrSymbol
              ).returns(
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfig::PermissionPolicy::Variants
              )
            end
            def self.new(type:)
            end
          end
        end
      end
    end
  end
end
