# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # @see Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles::Credentials#create
            class CredentialCreateParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              # @!attribute bundle_id
              #   The Bundle's identifier, starting with `capp_`.
              #
              #   @return [String]
              required :bundle_id, String

              # @!attribute allowed_hosts
              #   The hosts to send the credential to. 1 to 100 entries. An entry is a hostname,
              #   or `*.` followed by a domain.
              #
              #   @return [Array<String>]
              required :allowed_hosts, Anthropic::Internal::Type::ArrayOf[String]

              # @!attribute auth
              #   How the credential authenticates.
              #
              #   @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam]
              required :auth,
                       union: -> {
                         Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialAuthParam
                       }

              # @!attribute display_name
              #   A single-line name, up to 255 characters.
              #
              #   @return [String]
              required :display_name, String

              # @!attribute path_prefixes
              #   The starts of the paths to send the credential to. Up to 8 entries of up to 128
              #   bytes, each starting with `/`. Null or an empty list allows every path.
              #
              #   @return [Array<String>, nil]
              optional :path_prefixes, Anthropic::Internal::Type::ArrayOf[String], nil?: true

              # @!attribute betas
              #   This endpoint is in beta: requests must send
              #   `experimental-claude-tag-2026-10-21` in this header.
              #
              #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
              optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

              # @!method initialize(bundle_id:, allowed_hosts:, auth:, display_name:, path_prefixes: nil, betas: nil, request_options: {})
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::CredentialCreateParams}
              #   for more details.
              #
              #   @param bundle_id [String] The Bundle's identifier, starting with `capp_`.
              #
              #   @param allowed_hosts [Array<String>] The hosts to send the credential to. 1 to 100 entries.
              #
              #   @param auth [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBearerAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialBasicAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialGCPServiceAccountKeyAuthParam, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleCredentialOAuth2JWTBearerAuthParam] How the credential authenticates.
              #
              #   @param display_name [String] A single-line name, up to 255 characters.
              #
              #   @param path_prefixes [Array<String>, nil] The starts of the paths to send the credential to.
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
