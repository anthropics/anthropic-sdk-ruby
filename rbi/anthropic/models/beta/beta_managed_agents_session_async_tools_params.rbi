# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsSessionAsyncToolsParams =
      Beta::BetaManagedAgentsSessionAsyncToolsParams

    module Beta
      # Whether the agent can keep working and respond to messages while its tool calls
      # run.
      module BetaManagedAgentsSessionAsyncToolsParams
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsEnabledParams,
              Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsDisabledParams
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsParams::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ENABLED =
            T.let(
              :enabled,
              Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsParams::Type::TaggedSymbol
            )
          DISABLED =
            T.let(
              :disabled,
              Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsParams::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsParams::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[
              Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsParams::Variants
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
              Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsParams::Type::OrSymbol
          ).returns(
            Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsParams::Variants
          )
        end
        def self.new(type:)
        end
      end
    end
  end
end
