# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # @see Anthropic::Resources::Organization::TelemetryDestinations#test_
      class TelemetryDestinationTestResponse < Anthropic::Internal::Type::BaseModel
        # @!attribute result
        #   How the test went: `success` when the destination answered with a 2xx status,
        #   else `failure` with the reason.
        #
        #   @return [Anthropic::Models::Organization::TelemetryDestinationTestSuccess, Anthropic::Models::Organization::TelemetryDestinationTestFailure]
        required :result, union: -> { Anthropic::Organization::TelemetryDestinationTestResult }

        # @!attribute type
        #
        #   @return [Symbol, :telemetry_destination_test]
        required :type, const: :telemetry_destination_test

        # @!method initialize(result:, type: :telemetry_destination_test)
        #   The result of one test span sent to a destination.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Organization::TelemetryDestinationTestResponse} for more
        #   details.
        #
        #   @param result [Anthropic::Models::Organization::TelemetryDestinationTestSuccess, Anthropic::Models::Organization::TelemetryDestinationTestFailure] How the test went: `success` when the destination answered with a 2xx status…
        #
        #   @param type [Symbol, :telemetry_destination_test]
      end
    end
  end
end
