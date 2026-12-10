# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsFileNotFoundRunError =
      Beta::BetaManagedAgentsFileNotFoundRunError

    module Beta
      # @deprecated BetaManagedAgentsFileNotFoundRunError has been renamed to
      # BetaManagedAgentsFileNotFoundRunErrorObject
      BetaManagedAgentsFileNotFoundRunError =
        Anthropic::Models::Beta::BetaManagedAgentsFileNotFoundRunErrorObject
    end
  end
end
