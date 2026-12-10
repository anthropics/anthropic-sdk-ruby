# typed: strong

module Anthropic
  module Models
    # The model does not accept the name of an MCP server that the request names, in
    # `mcp_servers` or in an `mcp_tool_use` block. Rename the server everywhere the
    # request names it, then retry.
    class BetaMCPServerNameInvalidError < Anthropic::Errors::BadRequestError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::BetaMCPServerNameInvalidErrorDetails) }
      def details
      end
    end
  end
end
