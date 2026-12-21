# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # @see Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Credentials#update
            class CredentialUpdateParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              # @!attribute bundle_id
              #   The Bundle's identifier, starting with `capp_`.
              #
              #   @return [String]
              required :bundle_id, String

              # @!attribute credential_id
              #   The credential's identifier, starting with `apc_`.
              #
              #   @return [String]
              required :credential_id, String

              # @!attribute allowed_hosts
              #   The hosts to send the credential to, as the whole list. 1 to 100 entries. An
              #   entry is a hostname, or `*.` followed by a domain.
              #
              #   @return [Array<String>, nil]
              optional :allowed_hosts, Anthropic::Internal::Type::ArrayOf[String]

              # @!attribute auth
              #   How the credential authenticates. Its `type` must match the credential's. For
              #   `bearer` and `basic`, it replaces the whole object. For
              #   `gcp_service_account_key` and `oauth2_jwt_bearer`, a field left out is
              #   unchanged.
              #
              #   @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate, nil]
              optional :auth,
                       union: -> {
                         Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthUpdate
                       }

              # @!attribute display_name
              #   A single-line name, up to 255 characters.
              #
              #   @return [String, nil]
              optional :display_name, String

              # @!attribute path_prefixes
              #   The starts of the paths to send the credential to, as the whole list. Up to 8
              #   entries of up to 128 bytes, each starting with `/`. Null or an empty list allows
              #   every path.
              #
              #   @return [Array<String>, nil]
              optional :path_prefixes, Anthropic::Internal::Type::ArrayOf[String], nil?: true

              # @!attribute betas
              #   This endpoint is in beta: requests must send
              #   `experimental-claude-tag-2026-10-21` in this header.
              #
              #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
              optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

              # @!method initialize(bundle_id:, credential_id:, allowed_hosts: nil, auth: nil, display_name: nil, path_prefixes: nil, betas: nil, request_options: {})
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::CredentialUpdateParams}
              #   for more details.
              #
              #   @param bundle_id [String] The Bundle's identifier, starting with `capp_`.
              #
              #   @param credential_id [String] The credential's identifier, starting with `apc_`.
              #
              #   @param allowed_hosts [Array<String>] The hosts to send the credential to, as the whole list. 1 to 100 entries.
              #
              #   @param auth [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthUpdate, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthUpdate] How the credential authenticates. Its `type` must match the credential's.
              #
              #   @param display_name [String] A single-line name, up to 255 characters.
              #
              #   @param path_prefixes [Array<String>, nil] The starts of the paths to send the credential to, as the whole list.
              #
              #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send…
              #
              #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
            end
          end
        end
      end
    end
  end
end
