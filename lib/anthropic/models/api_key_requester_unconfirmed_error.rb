# frozen_string_literal: true

module Anthropic
  module Models
    # The API could not confirm that this request came from your organization, so it
    # refused a change to an API key. If you were updating an API key, the key did not
    # change. If you were archiving a service account, it is archived, but some of its
    # API keys are not. If you were removing a user, they are still a member, but they
    # may be signed out and some of their API keys may be turned off. It is safe to
    # send the same request again. If the error continues, contact Anthropic support
    # and give them the `request_id` from this response.
    class APIKeyRequesterUnconfirmedError < Anthropic::Errors::PermissionDeniedError
      # @!method error_code
      #   @return [Symbol, :api_key_requester_unconfirmed]

      # @return [Anthropic::Models::APIKeyRequesterUnconfirmedErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::APIKeyRequesterUnconfirmedErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
