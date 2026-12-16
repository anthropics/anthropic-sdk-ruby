# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # @see Anthropic::Resources::Organization::TelemetryDestinations#retrieve
      class TelemetryDestinationRetrieveParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        # @!attribute destination_id
        #   ID of the destination (`tdst_...`).
        #
        #   @return [String]
        required :destination_id, String

        # @!method initialize(destination_id:, request_options: {})
        #   @param destination_id [String] ID of the destination (`tdst_...`).
        #
        #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
