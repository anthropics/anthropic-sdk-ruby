# frozen_string_literal: true

module Anthropic
  module Models
    class OrganizationURLFetchDisabledErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :organization_url_fetch_disabled]
      required :error_code, const: :organization_url_fetch_disabled

      # @!method initialize(error_code: :organization_url_fetch_disabled)
      #   Anthropic has turned off URL image and document sources, the `web_fetch` tool
      #   and `mcp_servers` for the organization, so the request cannot use them.
      #
      #   @param error_code [Symbol, :organization_url_fetch_disabled]
    end
  end
end
