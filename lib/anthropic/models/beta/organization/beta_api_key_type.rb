# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # Type of an API key.
        module BetaAPIKeyType
          extend Anthropic::Internal::Type::Enum

          LEGACY_ADMIN = :legacy_admin
          LEGACY_WORKSPACE = :legacy_workspace
          SERVICE_ACCOUNT = :service_account
          USER = :user

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
