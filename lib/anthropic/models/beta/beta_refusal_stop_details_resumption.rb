# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module BetaRefusalStopDetailsResumption
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # This refusal has a token for another model.
        variant :available_on_other_model, -> { Anthropic::Beta::BetaResumptionAvailableOnOtherModel }

        # This stop has no token.
        variant :unavailable, -> { Anthropic::Beta::BetaResumptionUnavailable }

        module Type
          extend Anthropic::Internal::Type::Enum

          AVAILABLE_ON_OTHER_MODEL = :available_on_other_model
          UNAVAILABLE = :unavailable

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaResumptionAvailableOnOtherModel, Anthropic::Models::Beta::BetaResumptionUnavailable)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::BetaRefusalStopDetailsResumption} for more details.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaRefusalStopDetailsResumption::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [String] :token Opaque token that lets another model take over the turn.
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaResumptionAvailableOnOtherModel, Anthropic::Models::Beta::BetaResumptionUnavailable]
        def self.new(type:, **args)
          case type.to_sym
          when :available_on_other_model
            Anthropic::Beta::BetaResumptionAvailableOnOtherModel.new(**args)
          when :unavailable
            Anthropic::Beta::BetaResumptionUnavailable.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaRefusalStopDetailsResumption = Beta::BetaRefusalStopDetailsResumption
  end
end
