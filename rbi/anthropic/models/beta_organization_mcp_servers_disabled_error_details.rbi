# typed: strong

module Anthropic
  module Models
    class BetaOrganizationMCPServersDisabledErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::BetaOrganizationMCPServersDisabledErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # An admin of the organization has turned off MCP servers in the Console, so the
      # request cannot use `mcp_servers`.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :organization_mcp_servers_disabled)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
