# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaPluginMarketplaceValidationPluginErrorObject < Anthropic::Internal::Type::BaseModel
          # @!attribute error
          #   Why the plugin would be skipped by a synchronization.
          #
          #   @return [String]
          required :error, String

          # @!attribute error_code
          #   A stable identifier for the reason — the value to branch on. For these codes,
          #   try the same request again later: `marketplace_host_rate_limited`,
          #   `marketplace_host_server_error`, `marketplace_host_timeout`,
          #   `marketplace_host_unreachable`, `marketplace_repo_access_denied`,
          #   `marketplace_sync_transient_fetch_budget_exhausted`. Any other code usually
          #   means something to fix, which `error` describes. More codes may be added.
          #
          #   @return [String]
          required :error_code, String

          # @!attribute name
          #   The plugin's name, as its entry in marketplace.json declares it.
          #
          #   @return [String]
          required :name, String

          # @!method initialize(error:, error_code:, name:)
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaPluginMarketplaceValidationPluginErrorObject}
          #   for more details.
          #
          #   @param error [String] Why the plugin would be skipped by a synchronization.
          #
          #   @param error_code [String] A stable identifier for the reason — the value to branch on.
          #
          #   @param name [String] The plugin's name, as its entry in marketplace.json declares it.
        end
      end
    end
  end
end
