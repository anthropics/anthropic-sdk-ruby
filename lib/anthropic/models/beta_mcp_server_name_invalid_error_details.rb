# frozen_string_literal: true

module Anthropic
  module Models
    class BetaMCPServerNameInvalidErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :mcp_server_name_invalid]
      required :error_code, const: :mcp_server_name_invalid

      # @!method initialize(error_code: :mcp_server_name_invalid)
      #   The model does not accept the name of an MCP server that the request names, in
      #   `mcp_servers` or in an `mcp_tool_use` block. Rename the server everywhere the
      #   request names it, then retry.
      #
      #   @param error_code [Symbol, :mcp_server_name_invalid]
    end
  end
end
