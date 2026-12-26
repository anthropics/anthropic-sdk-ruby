# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsVaultNotFoundRunError =
      Beta::BetaManagedAgentsVaultNotFoundRunError

    module Beta
      # @deprecated BetaManagedAgentsVaultNotFoundRunError has been renamed to
      # BetaManagedAgentsVaultNotFoundRunErrorObject
      BetaManagedAgentsVaultNotFoundRunError =
        Anthropic::Models::Beta::BetaManagedAgentsVaultNotFoundRunErrorObject
    end
  end
end
