# typed: strong

module Anthropic
  module Models
    # Anthropic has turned off URL image and document sources, the `web_fetch` tool
    # and `mcp_servers` for the organization, so the request cannot use them.
    class OrganizationURLFetchDisabledError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::OrganizationURLFetchDisabledErrorDetails) }
      def details
      end
    end
  end
end
