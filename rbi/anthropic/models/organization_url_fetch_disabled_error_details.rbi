# typed: strong

module Anthropic
  module Models
    class OrganizationURLFetchDisabledErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::OrganizationURLFetchDisabledErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # Anthropic has turned off URL image and document sources, the `web_fetch` tool
      # and `mcp_servers` for the organization, so the request cannot use them.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :organization_url_fetch_disabled)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
