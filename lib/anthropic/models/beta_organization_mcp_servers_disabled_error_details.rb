# frozen_string_literal: true

module Anthropic
  module Models
    class BetaOrganizationMCPServersDisabledErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :organization_mcp_servers_disabled]
      required :error_code, const: :organization_mcp_servers_disabled

      # @!method initialize(error_code: :organization_mcp_servers_disabled)
      #   An admin of the organization has turned off MCP servers in the Console, so the
      #   request cannot use `mcp_servers`.
      #
      #   @param error_code [Symbol, :organization_mcp_servers_disabled]
    end
  end
end
