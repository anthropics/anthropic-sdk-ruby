# typed: strong

module Anthropic
  module Models
    module Organization
      class TelemetryDestinationDeliveryHealth < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::TelemetryDestinationDeliveryHealth,
              Anthropic::Internal::AnyHash
            )
          end

        # The most recent results of the deliveries of spans to this destination.
        sig do
          returns(
            Anthropic::Organization::TelemetryDestinationSignalDeliveryHealth
          )
        end
        attr_reader :traces

        sig do
          params(
            traces:
              Anthropic::Organization::TelemetryDestinationSignalDeliveryHealth::OrHash
          ).void
        end
        attr_writer :traces

        # The most recent delivery results that the API records for a telemetry
        # destination.
        #
        # Changes to the destination's configuration or state don't reset these fields.
        # Changes to these fields don't change `updated_at`. The values can lag behind the
        # latest deliveries.
        #
        # See the
        # [OpenTelemetry export guide](https://platform.claude.com/docs/en/manage-claude/opentelemetry/api#delivery-and-health)
        # to learn how the API delivers spans and when it disables a destination.
        sig do
          params(
            traces:
              Anthropic::Organization::TelemetryDestinationSignalDeliveryHealth::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # The most recent results of the deliveries of spans to this destination.
          traces:
        )
        end

        sig do
          override.returns(
            {
              traces:
                Anthropic::Organization::TelemetryDestinationSignalDeliveryHealth
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
