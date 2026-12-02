# frozen_string_literal: true

module Anthropic
  module Models
    # Anthropic has turned off URL image and document sources, the `web_fetch` tool
    # and `mcp_servers` for the organization, so the request cannot use them.
    class OrganizationURLFetchDisabledError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :organization_url_fetch_disabled]

      # @return [Anthropic::Models::OrganizationURLFetchDisabledErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::OrganizationURLFetchDisabledErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
