# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsUnknownRunError = Beta::BetaManagedAgentsUnknownRunError

    module Beta
      # @deprecated BetaManagedAgentsUnknownRunError has been renamed to
      # BetaManagedAgentsUnknownRunErrorObject
      BetaManagedAgentsUnknownRunError =
        Anthropic::Models::Beta::BetaManagedAgentsUnknownRunErrorObject
    end
  end
end
