# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module BetaStopDetailsResumption
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # This stop has a token.
        variant :available, -> { Anthropic::Beta::BetaResumptionAvailable }

        # This stop has no token.
        variant :unavailable, -> { Anthropic::Beta::BetaResumptionUnavailable }

        module Type
          extend Anthropic::Internal::Type::Enum

          AVAILABLE = :available
          UNAVAILABLE = :unavailable

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaResumptionAvailable, Anthropic::Models::Beta::BetaResumptionUnavailable)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::BetaStopDetailsResumption} for more details.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaStopDetailsResumption::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [String] :token Opaque token that continues the turn.
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaResumptionAvailable, Anthropic::Models::Beta::BetaResumptionUnavailable]
        def self.new(type:, **args)
          case type.to_sym
          when :available
            Anthropic::Beta::BetaResumptionAvailable.new(**args)
          when :unavailable
            Anthropic::Beta::BetaResumptionUnavailable.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaStopDetailsResumption = Beta::BetaStopDetailsResumption
  end
end
