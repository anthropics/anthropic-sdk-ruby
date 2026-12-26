# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaTelemetryDestinationDeliveryHealth < Anthropic::Internal::Type::BaseModel
          # @!attribute traces
          #   The most recent results of the deliveries of spans to this destination.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaTelemetryDestinationSignalDeliveryHealth]
          required :traces, -> { Anthropic::Beta::Organization::BetaTelemetryDestinationSignalDeliveryHealth }

          # @!method initialize(traces:)
          #   The most recent delivery results that the API records for a telemetry
          #   destination.
          #
          #   Changes to the destination's configuration or state don't reset these fields.
          #   Changes to these fields don't change `updated_at`. The values can lag behind the
          #   latest deliveries.
          #
          #   See the
          #   [OpenTelemetry export guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#delivery-and-health)
          #   to learn how the API delivers spans and when it disables a destination.
          #
          #   @param traces [Anthropic::Models::Beta::Organization::BetaTelemetryDestinationSignalDeliveryHealth] The most recent results of the deliveries of spans to this destination.
        end
      end
    end
  end
end
