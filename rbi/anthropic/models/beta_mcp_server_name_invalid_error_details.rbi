# typed: strong

module Anthropic
  module Models
    class BetaMCPServerNameInvalidErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::BetaMCPServerNameInvalidErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The model does not accept the name of an MCP server that the request names, in
      # `mcp_servers` or in an `mcp_tool_use` block. Rename the server everywhere the
      # request names it, then retry.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :mcp_server_name_invalid)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
