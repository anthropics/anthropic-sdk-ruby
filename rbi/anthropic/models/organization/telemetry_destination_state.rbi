# typed: strong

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

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Organization::TelemetryDestinationStateEnabled,
              Anthropic::Organization::TelemetryDestinationStateDisabled
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                Anthropic::Organization::TelemetryDestinationState::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ENABLED =
            T.let(
              :enabled,
              Anthropic::Organization::TelemetryDestinationState::Type::TaggedSymbol
            )
          DISABLED =
            T.let(
              :disabled,
              Anthropic::Organization::TelemetryDestinationState::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Organization::TelemetryDestinationState::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[
              Anthropic::Organization::TelemetryDestinationState::Variants
            ]
          )
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type:
              Anthropic::Organization::TelemetryDestinationState::Type::OrSymbol,
            reason:
              T.any(
                Anthropic::Organization::TelemetryDestinationDisabledReasonCaller::OrHash,
                Anthropic::Organization::TelemetryDestinationDisabledReasonSustainedFailure::OrHash,
                Anthropic::Organization::TelemetryDestinationDisabledReasonInvalidAddress::OrHash,
                Anthropic::Organization::TelemetryDestinationDisabledReasonRedirect::OrHash
              )
          ).returns(
            Anthropic::Organization::TelemetryDestinationState::Variants
          )
        end
        def self.new(
          type:,
          # Whether a caller or the API disabled the destination and, when the API did, why.
          # Read-only.
          reason: nil
        )
        end
      end
    end
  end
end
