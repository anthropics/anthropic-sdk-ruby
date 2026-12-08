# frozen_string_literal: true

module Anthropic
  module Models
    # This workspace's storage isn't ready. Try again in a minute. If it still isn't
    # ready after 10 minutes, check its status under Storage destinations in the
    # Claude Console, then contact your Anthropic account team.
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
