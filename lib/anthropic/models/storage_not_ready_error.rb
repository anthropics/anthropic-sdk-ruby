# frozen_string_literal: true

module Anthropic
  module Models
    # This workspace isn't ready yet: it's still being connected to its storage. Try
    # again in a few minutes.
    class StorageNotReadyError < Anthropic::Errors::ServiceUnavailableError
      # @!method error_code
      #   @return [Symbol, :storage_not_ready]

      # @return [Anthropic::Models::StorageNotReadyErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::StorageNotReadyErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
