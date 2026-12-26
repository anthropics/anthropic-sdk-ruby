# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaIncompleteMCPToolUseBlock < Anthropic::Internal::Type::BaseModel
        # @!attribute name
        #
        #   @return [String]
        required :name, String

        # @!attribute partial_json
        #   The input so far. It can be empty, and it can be invalid JSON.
        #
        #   @return [String]
        required :partial_json, String

        # @!attribute server_name
        #
        #   @return [String]
        required :server_name, String

        # @!attribute tool_use_id
        #
        #   @return [String]
        required :tool_use_id, String

        # @!attribute type
        #
        #   @return [Symbol, :incomplete_mcp_tool_use]
        required :type, const: :incomplete_mcp_tool_use

        # @!method initialize(name:, partial_json:, server_name:, tool_use_id:, type: :incomplete_mcp_tool_use)
        #   @param name [String]
        #
        #   @param partial_json [String] The input so far. It can be empty, and it can be invalid JSON.
        #
        #   @param server_name [String]
        #
        #   @param tool_use_id [String]
        #
        #   @param type [Symbol, :incomplete_mcp_tool_use]
      end
    end

    BetaIncompleteMCPToolUseBlock = Beta::BetaIncompleteMCPToolUseBlock
  end
end
