# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # What the revert does: restore the member's earlier per-user amount, or remove
        # this limit so an inherited one applies again.
        module BetaSpendLimitAutoRaiseRevertsTo
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # The member had a per-user limit before the raise. The revert restores
          # this amount.
          variant :amount, -> { Anthropic::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToAmount }

          # The member had no per-user limit for this period before the raise. The
          # revert removes this limit, and any inherited limit applies again.
          variant :inherited, -> { Anthropic::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToInherited }

          module Type
            extend Anthropic::Internal::Type::Enum

            AMOUNT = :amount
            INHERITED = :inherited

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToAmount, Anthropic::Models::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToInherited)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Organization::BetaSpendLimitAutoRaiseRevertsTo} for
          # more details.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Organization::BetaSpendLimitAutoRaiseRevertsTo::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String] :amount The per-user limit the member had before the raise, as a non-negative integer de
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToAmount, Anthropic::Models::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToInherited]
          def self.new(type:, **args)
            case type.to_sym
            when :amount
              Anthropic::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToAmount.new(**args)
            when :inherited
              Anthropic::Beta::Organization::BetaSpendLimitAutoRaiseRevertsToInherited.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
