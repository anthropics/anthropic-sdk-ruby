# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDeletedTelemetryDestination < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaDeletedTelemetryDestination,
                Anthropic::Internal::AnyHash
              )
            end

          # ID of the deleted destination (`tdst_...`).
          sig { returns(String) }
          attr_accessor :telemetry_destination_id

          sig { returns(Symbol) }
          attr_accessor :type

          # Confirmation that a destination was deleted.
          sig do
            params(telemetry_destination_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # ID of the deleted destination (`tdst_...`).
            telemetry_destination_id:,
            type: :telemetry_destination_deleted
          )
          end

          sig do
            override.returns({ telemetry_destination_id: String, type: Symbol })
          end
          def to_hash
          end
        end
      end
    end
  end
end
