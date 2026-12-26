# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      class TelemetryDestinationStateDisabled < Anthropic::Internal::Type::BaseModel
        # @!attribute reason
        #   Whether a caller or the API disabled the destination and, when the API did, why.
        #   Read-only.
        #
        #   @return [Anthropic::Models::Organization::TelemetryDestinationDisabledReasonCaller, Anthropic::Models::Organization::TelemetryDestinationDisabledReasonSustainedFailure, Anthropic::Models::Organization::TelemetryDestinationDisabledReasonInvalidAddress, Anthropic::Models::Organization::TelemetryDestinationDisabledReasonRedirect]
        required :reason, union: -> { Anthropic::Organization::TelemetryDestinationDisabledReason }

        # @!attribute type
        #
        #   @return [Symbol, :disabled]
        required :type, const: :disabled

        # @!method initialize(reason:, type: :disabled)
        #   The API doesn't deliver anything to the telemetry destination.
        #
        #   Spans produced while it is disabled aren't delivered later.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Organization::TelemetryDestinationStateDisabled} for more
        #   details.
        #
        #   @param reason [Anthropic::Models::Organization::TelemetryDestinationDisabledReasonCaller, Anthropic::Models::Organization::TelemetryDestinationDisabledReasonSustainedFailure, Anthropic::Models::Organization::TelemetryDestinationDisabledReasonInvalidAddress, Anthropic::Models::Organization::TelemetryDestinationDisabledReasonRedirect] Whether a caller or the API disabled the destination and, when the API did, why.
        #
        #   @param type [Symbol, :disabled]
      end
    end
  end
end
