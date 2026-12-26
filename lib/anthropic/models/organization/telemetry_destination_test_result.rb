# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # The outcome of a test: `success`, or `failure` with the reason.
      module TelemetryDestinationTestResult
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # The destination answered the test span with a 2xx status.
        variant :success, -> { Anthropic::Organization::TelemetryDestinationTestSuccess }

        # The test span was not delivered.
        variant :failure, -> { Anthropic::Organization::TelemetryDestinationTestFailure }

        module Type
          extend Anthropic::Internal::Type::Enum

          SUCCESS = :success
          FAILURE = :failure

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Organization::TelemetryDestinationTestSuccess, Anthropic::Models::Organization::TelemetryDestinationTestFailure)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Organization::TelemetryDestinationTestResult} for more
        # details.
        #
        # @param type [Symbol, Anthropic::Models::Organization::TelemetryDestinationTestResult::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [String] :error A message that describes why the test span was not delivered, including the…
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Organization::TelemetryDestinationTestSuccess, Anthropic::Models::Organization::TelemetryDestinationTestFailure]
        def self.new(type:, **args)
          case type.to_sym
          when :success
            Anthropic::Organization::TelemetryDestinationTestSuccess.new(**args)
          when :failure
            Anthropic::Organization::TelemetryDestinationTestFailure.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end
  end
end
