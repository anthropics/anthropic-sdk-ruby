# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::TelemetryDestinations#delete
        class BetaDeletedTelemetryDestination < Anthropic::Internal::Type::BaseModel
          # @!attribute telemetry_destination_id
          #   ID of the deleted destination (`tdst_...`).
          #
          #   @return [String]
          required :telemetry_destination_id, String

          # @!attribute type
          #
          #   @return [Symbol, :telemetry_destination_deleted]
          required :type, const: :telemetry_destination_deleted

          # @!method initialize(telemetry_destination_id:, type: :telemetry_destination_deleted)
          #   Confirmation that a destination was deleted.
          #
          #   @param telemetry_destination_id [String] ID of the deleted destination (`tdst_...`).
          #
          #   @param type [Symbol, :telemetry_destination_deleted]
        end
      end
    end
  end
end
