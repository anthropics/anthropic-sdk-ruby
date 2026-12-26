# typed: strong

module Anthropic
  module Models
    # An admin of the organization has turned off URL sources in the Console, so the
    # request cannot give an image or document by URL.
    class OrganizationMediaURLsDisabledError < Anthropic::Errors::PermissionDeniedError
      sig { returns(Symbol) }
      def error_code
      end

      sig { returns(Anthropic::OrganizationMediaURLsDisabledErrorDetails) }
      def details
      end
    end
  end
end
