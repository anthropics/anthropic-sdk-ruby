# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Vaults
        class BetaManagedAgentsMCPOAuthRefreshParams < Anthropic::Internal::Type::BaseModel
          # @!attribute client_id
          #   The OAuth client ID to use when refreshing the access token. It can't be changed
          #   after the credential is created.
          #
          #   @return [String]
          required :client_id, String

          # @!attribute refresh_token
          #   The OAuth refresh token that the API uses to get a new access token when the
          #   current one expires.
          #
          #   @return [String]
          required :refresh_token, String, sensitive: true

          # @!attribute token_endpoint
          #   Token endpoint URL used to refresh the access token.
          #
          #   @return [String]
          required :token_endpoint, String, sensitive: true

          # @!attribute token_endpoint_auth
          #
          #   @return [Anthropic::Models::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthNoneParam, Anthropic::Models::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthBasicParam, Anthropic::Models::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthPostParam]
          required :token_endpoint_auth,
                   union: -> {
                     Anthropic::Beta::Vaults::BetaManagedAgentsMCPOAuthRefreshParams::TokenEndpointAuth
                   }

          # @!attribute resource
          #   OAuth resource indicator.
          #
          #   @return [String, nil]
          optional :resource, String, nil?: true

          # @!attribute scope
          #   OAuth scope for the refresh request.
          #
          #   @return [String, nil]
          optional :scope, String, nil?: true

          # @!method initialize(client_id:, refresh_token:, token_endpoint:, token_endpoint_auth:, resource: nil, scope: nil)
          #   OAuth refresh token parameters for creating a credential with refresh support.
          #
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Vaults::BetaManagedAgentsMCPOAuthRefreshParams} for
          #   more details.
          #
          #   @param client_id [String] The OAuth client ID to use when refreshing the access token. It can't be changed
          #
          #   @param refresh_token [String] The OAuth refresh token that the API uses to get a new access token when the cur
          #
          #   @param token_endpoint [String] Token endpoint URL used to refresh the access token.
          #
          #   @param token_endpoint_auth [Anthropic::Models::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthNoneParam, Anthropic::Models::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthBasicParam, Anthropic::Models::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthPostParam]
          #
          #   @param resource [String, nil] OAuth resource indicator.
          #
          #   @param scope [String, nil] OAuth scope for the refresh request.

          # @see Anthropic::Models::Beta::Vaults::BetaManagedAgentsMCPOAuthRefreshParams#token_endpoint_auth
          module TokenEndpointAuth
            extend Anthropic::Internal::Type::Union

            discriminator :type

            # Token endpoint requires no client authentication.
            variant :none, -> { Anthropic::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthNoneParam }

            # Token endpoint uses HTTP Basic authentication with client credentials.
            variant :client_secret_basic,
                    -> { Anthropic::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthBasicParam }

            # Token endpoint uses POST body authentication with client credentials.
            variant :client_secret_post,
                    -> { Anthropic::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthPostParam }

            module Type
              extend Anthropic::Internal::Type::Enum

              NONE = :none
              CLIENT_SECRET_BASIC = :client_secret_basic
              CLIENT_SECRET_POST = :client_secret_post

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(Anthropic::Models::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthNoneParam, Anthropic::Models::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthBasicParam, Anthropic::Models::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthPostParam)]

            # Creates a new instance of the variant class whose `type` matches the given
            # value, passing the remaining arguments to its constructor.
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Vaults::BetaManagedAgentsMCPOAuthRefreshParams::TokenEndpointAuth}
            # for more details.
            #
            # @param type [Symbol, Anthropic::Models::Beta::Vaults::BetaManagedAgentsMCPOAuthRefreshParams::TokenEndpointAuth::Type, String]
            #
            # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
            #
            #   @option args [String] :client_secret The OAuth client secret, sent to `token_endpoint` with HTTP Basic authentication
            #
            # @raise [ArgumentError]
            # @return [Anthropic::Models::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthNoneParam, Anthropic::Models::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthBasicParam, Anthropic::Models::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthPostParam]
            def self.new(type:, **args)
              case type.to_sym
              when :none
                Anthropic::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthNoneParam.new(**args)
              when :client_secret_basic
                Anthropic::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthBasicParam.new(**args)
              when :client_secret_post
                Anthropic::Beta::Vaults::BetaManagedAgentsTokenEndpointAuthPostParam.new(**args)
              else
                raise ArgumentError, "unknown type: #{type}"
              end
            end
          end
        end
      end
    end
  end
end
