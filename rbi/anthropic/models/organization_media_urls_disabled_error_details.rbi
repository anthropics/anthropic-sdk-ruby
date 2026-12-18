# typed: strong

module Anthropic
  module Models
    class OrganizationMediaURLsDisabledErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::OrganizationMediaURLsDisabledErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # An admin of the organization has turned off URL sources in the Console, so the
      # request cannot give an image or document by URL.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :organization_media_urls_disabled)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
