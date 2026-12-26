# typed: strong

module Anthropic
  module Models
    # An admin of the organization has turned off MCP servers in the Console, so the
    # request cannot use `mcp_servers`.
    class BetaOrganizationMCPServersDisabledError < Anthropic::Errors::PermissionDeniedError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaOrganizationMCPServersDisabledErrorDetails) }
      def details
      end
    end
  end
end
