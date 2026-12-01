# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsMemoryToolConfigParams < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams,
                Anthropic::Internal::AnyHash
              )
            end

          # The memory tool this entry configures. At most one entry per tool.
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::OrSymbol
            )
          end
          attr_accessor :name

          # Whether this tool is enabled and available to Claude. Overrides the
          # default_config setting.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :enabled

          # Permission policy for this tool. Overrides the default_config setting.
          sig do
            returns(
              T.nilable(
                T.any(
                  Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy,
                  Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy,
                  Anthropic::Beta::BetaManagedAgentsAutoPolicy
                )
              )
            )
          end
          attr_accessor :permission_policy

          # Optional. Must equal `name`.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::OrSymbol
              )
            )
          end
          attr_reader :type

          sig do
            params(
              type:
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::OrSymbol
            ).void
          end
          attr_writer :type

          # Configuration override for a specific memory tool.
          sig do
            params(
              name:
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::OrSymbol,
              enabled: T.nilable(T::Boolean),
              permission_policy:
                T.nilable(
                  T.any(
                    Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy::OrHash,
                    Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy::OrHash,
                    Anthropic::Beta::BetaManagedAgentsAutoPolicy::OrHash
                  )
                ),
              type:
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The memory tool this entry configures. At most one entry per tool.
            name:,
            # Whether this tool is enabled and available to Claude. Overrides the
            # default_config setting.
            enabled: nil,
            # Permission policy for this tool. Overrides the default_config setting.
            permission_policy: nil,
            # Optional. Must equal `name`.
            type: nil
          )
          end

          sig do
            override.returns(
              {
                name:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::OrSymbol,
                enabled: T.nilable(T::Boolean),
                permission_policy:
                  T.nilable(
                    T.any(
                      Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy,
                      Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy,
                      Anthropic::Beta::BetaManagedAgentsAutoPolicy
                    )
                  ),
                type:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolName::OrSymbol
              }
            )
          end
          def to_hash
          end

          # Permission policy for this tool. Overrides the default_config setting.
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
                    Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams::PermissionPolicy::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ALWAYS_ALLOW =
                T.let(
                  :always_allow,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams::PermissionPolicy::Type::TaggedSymbol
                )
              ALWAYS_ASK =
                T.let(
                  :always_ask,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams::PermissionPolicy::Type::TaggedSymbol
                )
              AUTO =
                T.let(
                  :auto,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams::PermissionPolicy::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams::PermissionPolicy::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams::PermissionPolicy::Variants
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
                  Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams::PermissionPolicy::Type::OrSymbol
              ).returns(
                Anthropic::Beta::Bedrock::BetaManagedAgentsMemoryToolConfigParams::PermissionPolicy::Variants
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
