# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # Whether a telemetry destination receives deliveries.
      #
      # A caller can set either state. The API also disables an enabled destination on
      # its own in some cases. The `reason` of the disabled state says whether a caller
      # or the API disabled the destination and, when the API did, why.
      #
      # See the
      # [OpenTelemetry export guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#delivery-and-health)
      # to learn when the API disables a destination.
      module TelemetryDestinationState
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # The telemetry destination receives the spans of the workspaces that it covers.
        variant :enabled, -> { Anthropic::Organization::TelemetryDestinationStateEnabled }

        # The API doesn't deliver anything to the telemetry destination.
        #
        # Spans produced while it is disabled aren't delivered later.
        variant :disabled, -> { Anthropic::Organization::TelemetryDestinationStateDisabled }

        module Type
          extend Anthropic::Internal::Type::Enum

          ENABLED = :enabled
          DISABLED = :disabled

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Organization::TelemetryDestinationStateEnabled, Anthropic::Models::Organization::TelemetryDestinationStateDisabled)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::TelemetryDestinationState} for more details.
        #
        # @param type [Symbol, Anthropic::Models::Organization::TelemetryDestinationState::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [Anthropic::Models::Organization::TelemetryDestinationDisabledReasonCaller, Anthropic::Models::Organization::TelemetryDestinationDisabledReasonSustainedFailure, Anthropic::Models::Organization::TelemetryDestinationDisabledReasonInvalidAddress, Anthropic::Models::Organization::TelemetryDestinationDisabledReasonRedirect] :reason Whether a caller or the API disabled the destination and, when the API did, why.
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Organization::TelemetryDestinationStateEnabled, Anthropic::Models::Organization::TelemetryDestinationStateDisabled]
        def self.new(type:, **args)
          case type.to_sym
          when :enabled
            Anthropic::Organization::TelemetryDestinationStateEnabled.new(**args)
          when :disabled
            Anthropic::Organization::TelemetryDestinationStateDisabled.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end
  end
end
