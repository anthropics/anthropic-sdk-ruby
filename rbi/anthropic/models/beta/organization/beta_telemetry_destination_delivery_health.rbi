# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaTelemetryDestinationDeliveryHealth < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaTelemetryDestinationDeliveryHealth,
                Anthropic::Internal::AnyHash
              )
            end

          # The most recent results of the deliveries of spans to this destination.
          sig do
            returns(
              Anthropic::Beta::Organization::BetaTelemetryDestinationSignalDeliveryHealth
            )
          end
          attr_reader :traces

          sig do
            params(
              traces:
                Anthropic::Beta::Organization::BetaTelemetryDestinationSignalDeliveryHealth::OrHash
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
                Anthropic::Beta::Organization::BetaTelemetryDestinationSignalDeliveryHealth::OrHash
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
                  Anthropic::Beta::Organization::BetaTelemetryDestinationSignalDeliveryHealth
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
