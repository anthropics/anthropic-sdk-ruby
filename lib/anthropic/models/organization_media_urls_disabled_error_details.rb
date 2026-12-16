# frozen_string_literal: true

module Anthropic
  module Models
    class OrganizationMediaURLsDisabledErrorDetails < Anthropic::Internal::Type::BaseModel
      # @!attribute error_code
      #
      #   @return [Symbol, :organization_media_urls_disabled]
      required :error_code, const: :organization_media_urls_disabled

      # @!method initialize(error_code: :organization_media_urls_disabled)
      #   An admin of the organization has turned off URL sources in the Console, so the
      #   request cannot give an image or document by URL.
      #
      #   @param error_code [Symbol, :organization_media_urls_disabled]
    end
  end
end
