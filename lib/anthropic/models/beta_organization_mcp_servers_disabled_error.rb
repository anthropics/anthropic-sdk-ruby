# frozen_string_literal: true

module Anthropic
  module Models
    # An admin of the organization has turned off MCP servers in the Console, so the
    # request cannot use `mcp_servers`.
    class BetaOrganizationMCPServersDisabledError < Anthropic::Errors::PermissionDeniedError
      # @!method error_code
      #   @return [Symbol, :organization_mcp_servers_disabled]

      # @return [Anthropic::Models::BetaOrganizationMCPServersDisabledErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaOrganizationMCPServersDisabledErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
