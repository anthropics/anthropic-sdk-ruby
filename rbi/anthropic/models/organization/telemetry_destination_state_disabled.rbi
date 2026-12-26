# typed: strong

module Anthropic
  module Models
    module Organization
      class TelemetryDestinationStateDisabled < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::TelemetryDestinationStateDisabled,
              Anthropic::Internal::AnyHash
            )
          end

        # Whether a caller or the API disabled the destination and, when the API did, why.
        # Read-only.
        sig do
          returns(
            Anthropic::Organization::TelemetryDestinationDisabledReason::Variants
          )
        end
        attr_accessor :reason

        sig { returns(Symbol) }
        attr_accessor :type

        # The API doesn't deliver anything to the telemetry destination.
        #
        # Spans produced while it is disabled aren't delivered later.
        sig do
          params(
            reason:
              T.any(
                Anthropic::Organization::TelemetryDestinationDisabledReasonCaller::OrHash,
                Anthropic::Organization::TelemetryDestinationDisabledReasonSustainedFailure::OrHash,
                Anthropic::Organization::TelemetryDestinationDisabledReasonInvalidAddress::OrHash,
                Anthropic::Organization::TelemetryDestinationDisabledReasonRedirect::OrHash
              ),
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Whether a caller or the API disabled the destination and, when the API did, why.
          # Read-only.
          reason:,
          type: :disabled
        )
        end

        sig do
          override.returns(
            {
              reason:
                Anthropic::Organization::TelemetryDestinationDisabledReason::Variants,
              type: Symbol
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
