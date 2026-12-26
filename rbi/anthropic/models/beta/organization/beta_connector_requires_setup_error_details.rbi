# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaConnectorRequiresSetupErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The input the connector needs: `url_choice`, a choice of URL;
          # `organization_url`, an organization-specific URL; `oauth_client`, the
          # organization's own OAuth client; `install_settings`, a choice of sign-in method
          # or other install settings; `publisher_confirmation`, an owner's confirmation of
          # its unverified publisher; `owner_account`, a signed-in owner's account. Values
          # may be added, and any value means that an owner must enable the connector in
          # claude.ai.
          sig do
            returns(
              Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup::TaggedSymbol
            )
          end
          attr_accessor :setup

          # Enabling the connector needs input that only claude.ai's settings can take, so
          # it cannot be enabled through this API. An owner who enables it in claude.ai
          # approves the Connector Request.
          sig do
            params(
              setup:
                Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup::OrSymbol,
              error_code: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The input the connector needs: `url_choice`, a choice of URL;
            # `organization_url`, an organization-specific URL; `oauth_client`, the
            # organization's own OAuth client; `install_settings`, a choice of sign-in method
            # or other install settings; `publisher_confirmation`, an owner's confirmation of
            # its unverified publisher; `owner_account`, a signed-in owner's account. Values
            # may be added, and any value means that an owner must enable the connector in
            # claude.ai.
            setup:,
            error_code: :connector_requires_setup
          )
          end

          sig do
            override.returns(
              {
                error_code: Symbol,
                setup:
                  Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The input the connector needs: `url_choice`, a choice of URL;
          # `organization_url`, an organization-specific URL; `oauth_client`, the
          # organization's own OAuth client; `install_settings`, a choice of sign-in method
          # or other install settings; `publisher_confirmation`, an owner's confirmation of
          # its unverified publisher; `owner_account`, a signed-in owner's account. Values
          # may be added, and any value means that an owner must enable the connector in
          # claude.ai.
          module Setup
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            INSTALL_SETTINGS =
              T.let(
                :install_settings,
                Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup::TaggedSymbol
              )
            OAUTH_CLIENT =
              T.let(
                :oauth_client,
                Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup::TaggedSymbol
              )
            ORGANIZATION_URL =
              T.let(
                :organization_url,
                Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup::TaggedSymbol
              )
            OWNER_ACCOUNT =
              T.let(
                :owner_account,
                Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup::TaggedSymbol
              )
            PUBLISHER_CONFIRMATION =
              T.let(
                :publisher_confirmation,
                Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup::TaggedSymbol
              )
            URL_CHOICE =
              T.let(
                :url_choice,
                Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
