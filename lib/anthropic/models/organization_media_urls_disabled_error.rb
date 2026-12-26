# frozen_string_literal: true

module Anthropic
  module Models
    # An admin of the organization has turned off URL sources in the Console, so the
    # request cannot give an image or document by URL.
    class OrganizationMediaURLsDisabledError < Anthropic::Errors::PermissionDeniedError
      # @!method error_code
      #   @return [Symbol, :organization_media_urls_disabled]

      # @return [Anthropic::Models::OrganizationMediaURLsDisabledErrorDetails]
      def details
        Anthropic::Internal::Type::Converter.coerce(
          Anthropic::OrganizationMediaURLsDisabledErrorDetails,
          Anthropic::Internal::Util.dig(body, [:error, :details])
        )
      end
    end
  end
end
