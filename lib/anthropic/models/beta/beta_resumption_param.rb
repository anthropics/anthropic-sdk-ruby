# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module BetaResumptionParam
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # Pause the turn at a limit.
        variant :enabled, -> { Anthropic::Beta::BetaResumptionEnabled }

        # End the response at a limit.
        variant :disabled, -> { Anthropic::Beta::BetaResumptionDisabled }

        module Type
          extend Anthropic::Internal::Type::Enum

          ENABLED = :enabled
          DISABLED = :disabled

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaResumptionEnabled, Anthropic::Models::Beta::BetaResumptionDisabled)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::BetaResumptionParam} for more details.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaResumptionParam::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [String, nil] :token The token in `stop_details.resumption` of the response that this request…
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaResumptionEnabled, Anthropic::Models::Beta::BetaResumptionDisabled]
        def self.new(type:, **args)
          case type.to_sym
          when :enabled
            Anthropic::Beta::BetaResumptionEnabled.new(**args)
          when :disabled
            Anthropic::Beta::BetaResumptionDisabled.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaResumptionParam = Beta::BetaResumptionParam
  end
end
