# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsSessionAsyncTools =
      Beta::BetaManagedAgentsSessionAsyncTools

    module Beta
      # Whether the agent can keep working and respond to messages while its tool calls
      # run. Open union: clients must tolerate unknown variants.
      module BetaManagedAgentsSessionAsyncTools
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsEnabled,
              Anthropic::Beta::BetaManagedAgentsSessionAsyncToolsDisabled
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Beta::BetaManagedAgentsSessionAsyncTools::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ENABLED =
            T.let(
              :enabled,
              Anthropic::Beta::BetaManagedAgentsSessionAsyncTools::Type::TaggedSymbol
            )
          DISABLED =
            T.let(
              :disabled,
              Anthropic::Beta::BetaManagedAgentsSessionAsyncTools::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaManagedAgentsSessionAsyncTools::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[
              Anthropic::Beta::BetaManagedAgentsSessionAsyncTools::Variants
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
              Anthropic::Beta::BetaManagedAgentsSessionAsyncTools::Type::OrSymbol
          ).returns(
            Anthropic::Beta::BetaManagedAgentsSessionAsyncTools::Variants
          )
        end
        def self.new(type:)
        end
      end
    end
  end
end
