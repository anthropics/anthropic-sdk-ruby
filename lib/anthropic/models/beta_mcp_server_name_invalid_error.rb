# frozen_string_literal: true

module Anthropic
  module Models
    # The model does not accept the name of an MCP server that the request names, in
    # `mcp_servers` or in an `mcp_tool_use` block. Rename the server everywhere the
    # request names it, then retry.
    class BetaMCPServerNameInvalidError < Anthropic::Errors::BadRequestError
      # @!method error_code
      #   @return [Symbol, :mcp_server_name_invalid]

      # @return [Anthropic::Models::BetaMCPServerNameInvalidErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::BetaMCPServerNameInvalidErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
