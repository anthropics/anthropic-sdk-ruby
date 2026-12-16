# typed: strong

module Anthropic
  module Models
    module Organization
      class TelemetryDestinationTestResponse < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::TelemetryDestinationTestResponse,
              Anthropic::Internal::AnyHash
            )
          end

        # How the test went: `success` when the destination answered with a 2xx status,
        # else `failure` with the reason.
        sig do
          returns(
            Anthropic::Organization::TelemetryDestinationTestResult::Variants
          )
        end
        attr_accessor :result

        sig { returns(Symbol) }
        attr_accessor :type

        # The result of one test span sent to a destination.
        sig do
          params(
            result:
              T.any(
                Anthropic::Organization::TelemetryDestinationTestSuccess::OrHash,
                Anthropic::Organization::TelemetryDestinationTestFailure::OrHash
              ),
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # How the test went: `success` when the destination answered with a 2xx status,
          # else `failure` with the reason.
          result:,
          type: :telemetry_destination_test
        )
        end

        sig do
          override.returns(
            {
              result:
                Anthropic::Organization::TelemetryDestinationTestResult::Variants,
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
