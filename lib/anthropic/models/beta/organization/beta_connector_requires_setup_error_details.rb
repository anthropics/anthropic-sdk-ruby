# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorRequiresSetupErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :connector_requires_setup]
          required :error_code, const: :connector_requires_setup

          # @!attribute setup
          #   The input the connector needs: `url_choice`, a choice of URL;
          #   `organization_url`, an organization-specific URL; `oauth_client`, the
          #   organization's own OAuth client; `install_settings`, a choice of sign-in method
          #   or other install settings; `publisher_confirmation`, an owner's confirmation of
          #   its unverified publisher; `owner_account`, a signed-in owner's account. Values
          #   may be added, and any value means that an owner must enable the connector in
          #   claude.ai.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup]
          required :setup,
                   enum: -> { Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup }

          # @!method initialize(setup:, error_code: :connector_requires_setup)
          #   Enabling the connector needs input that only claude.ai's settings can take, so
          #   it cannot be enabled through this API. An owner who enables it in claude.ai
          #   approves the Connector Request.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaConnectorRequiresSetupErrorDetails}
          #   for more details.
          #
          #   @param setup [Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup] The input the connector needs: `url_choice`, a choice of URL; `organization_url`
          #
          #   @param error_code [Symbol, :connector_requires_setup]

          # The input the connector needs: `url_choice`, a choice of URL;
          # `organization_url`, an organization-specific URL; `oauth_client`, the
          # organization's own OAuth client; `install_settings`, a choice of sign-in method
          # or other install settings; `publisher_confirmation`, an owner's confirmation of
          # its unverified publisher; `owner_account`, a signed-in owner's account. Values
          # may be added, and any value means that an owner must enable the connector in
          # claude.ai.
          #
          # @see Anthropic::Models::Beta::Organization::BetaConnectorRequiresSetupErrorDetails#setup
          module Setup
            extend Anthropic::Internal::Type::Enum

            INSTALL_SETTINGS = :install_settings
            OAUTH_CLIENT = :oauth_client
            ORGANIZATION_URL = :organization_url
            OWNER_ACCOUNT = :owner_account
            PUBLISHER_CONFIRMATION = :publisher_confirmation
            URL_CHOICE = :url_choice

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
