# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # What the revert does: restore the member's earlier per-user amount, or remove
      # this limit so an inherited one applies again.
      module SpendLimitAutoRaiseRevertsTo
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # The member had a per-user limit before the raise. The revert restores
        # this amount.
        variant :amount, -> { Anthropic::Organization::SpendLimitAutoRaiseRevertsToAmount }

        # The member had no per-user limit for this period before the raise. The
        # revert removes this limit, and any inherited limit applies again.
        variant :inherited, -> { Anthropic::Organization::SpendLimitAutoRaiseRevertsToInherited }

        module Type
          extend Anthropic::Internal::Type::Enum

          AMOUNT = :amount
          INHERITED = :inherited

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Organization::SpendLimitAutoRaiseRevertsToAmount, Anthropic::Models::Organization::SpendLimitAutoRaiseRevertsToInherited)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::SpendLimitAutoRaiseRevertsTo} for more
        # details.
        #
        # @param type [Symbol, Anthropic::Models::Organization::SpendLimitAutoRaiseRevertsTo::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [String] :amount The per-user limit the member had before the raise, as a non-negative integer de
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Organization::SpendLimitAutoRaiseRevertsToAmount, Anthropic::Models::Organization::SpendLimitAutoRaiseRevertsToInherited]
        def self.new(type:, **args)
          case type.to_sym
          when :amount
            Anthropic::Organization::SpendLimitAutoRaiseRevertsToAmount.new(**args)
          when :inherited
            Anthropic::Organization::SpendLimitAutoRaiseRevertsToInherited.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end
  end
end
