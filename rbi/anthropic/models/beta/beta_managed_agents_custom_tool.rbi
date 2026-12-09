# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsCustomTool = Beta::BetaManagedAgentsCustomTool

    module Beta
      class BetaManagedAgentsCustomTool < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsCustomTool,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :description

        # JSON Schema for custom tool input parameters.
        sig { returns(Anthropic::Beta::BetaManagedAgentsCustomToolInputSchema) }
        attr_reader :input_schema

        sig do
          params(
            input_schema:
              Anthropic::Beta::BetaManagedAgentsCustomToolInputSchema::OrHash
          ).void
        end
        attr_writer :input_schema

        sig { returns(String) }
        attr_accessor :name

        sig { returns(Symbol) }
        attr_accessor :type

        # Permission policy for this tool. Can be absent when none was set, which means
        # always_allow.
        sig do
          returns(
            T.nilable(
              Anthropic::Beta::BetaManagedAgentsCustomTool::PermissionPolicy::Variants
            )
          )
        end
        attr_reader :permission_policy

        sig do
          params(
            permission_policy:
              T.any(
                Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy::OrHash,
                Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy::OrHash,
                Anthropic::Beta::BetaManagedAgentsAutoPolicy::OrHash
              )
          ).void
        end
        attr_writer :permission_policy

        # A custom tool as returned in API responses.
        sig do
          params(
            description: String,
            input_schema:
              Anthropic::Beta::BetaManagedAgentsCustomToolInputSchema::OrHash,
            name: String,
            permission_policy:
              T.any(
                Anthropic::Beta::BetaManagedAgentsAlwaysAllowPolicy::OrHash,
                Anthropic::Beta::BetaManagedAgentsAlwaysAskPolicy::OrHash,
                Anthropic::Beta::BetaManagedAgentsAutoPolicy::OrHash
              ),
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          description:,
          # JSON Schema for custom tool input parameters.
          input_schema:,
          name:,
          # Permission policy for this tool. Can be absent when none was set, which means
          # always_allow.
          permission_policy: nil,
          type: :custom
        )
        end

        sig do
          override.returns(
            {
              description: String,
              input_schema:
                Anthropic::Beta::BetaManagedAgentsCustomToolInputSchema,
              name: String,
              type: Symbol,
              permission_policy:
                Anthropic::Beta::BetaManagedAgentsCustomTool::PermissionPolicy::Variants
            }
          )
        end
        def to_hash
        end

        # Permission policy for this tool. Can be absent when none was set, which means
        # always_allow.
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
                  Anthropic::Beta::BetaManagedAgentsCustomTool::PermissionPolicy::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALWAYS_ALLOW =
              T.let(
                :always_allow,
                Anthropic::Beta::BetaManagedAgentsCustomTool::PermissionPolicy::Type::TaggedSymbol
              )
            ALWAYS_ASK =
              T.let(
                :always_ask,
                Anthropic::Beta::BetaManagedAgentsCustomTool::PermissionPolicy::Type::TaggedSymbol
              )
            AUTO =
              T.let(
                :auto,
                Anthropic::Beta::BetaManagedAgentsCustomTool::PermissionPolicy::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::BetaManagedAgentsCustomTool::PermissionPolicy::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaManagedAgentsCustomTool::PermissionPolicy::Variants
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
                Anthropic::Beta::BetaManagedAgentsCustomTool::PermissionPolicy::Type::OrSymbol
            ).returns(
              Anthropic::Beta::BetaManagedAgentsCustomTool::PermissionPolicy::Variants
            )
          end
          def self.new(type:)
          end
        end
      end
    end
  end
end
