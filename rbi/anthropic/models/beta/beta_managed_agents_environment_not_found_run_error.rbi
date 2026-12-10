# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsEnvironmentNotFoundRunError =
      Beta::BetaManagedAgentsEnvironmentNotFoundRunError

    module Beta
      # @deprecated BetaManagedAgentsEnvironmentNotFoundRunError has been renamed to
      # BetaManagedAgentsEnvironmentNotFoundRunErrorObject
      BetaManagedAgentsEnvironmentNotFoundRunError =
        Anthropic::Models::Beta::BetaManagedAgentsEnvironmentNotFoundRunErrorObject
    end
  end
end
