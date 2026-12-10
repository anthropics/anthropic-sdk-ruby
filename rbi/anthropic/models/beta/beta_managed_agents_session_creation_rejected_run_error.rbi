# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsSessionCreationRejectedRunError =
      Beta::BetaManagedAgentsSessionCreationRejectedRunError

    module Beta
      # @deprecated BetaManagedAgentsSessionCreationRejectedRunError has been renamed to
      # BetaManagedAgentsSessionCreationRejectedRunErrorObject
      BetaManagedAgentsSessionCreationRejectedRunError =
        Anthropic::Models::Beta::BetaManagedAgentsSessionCreationRejectedRunErrorObject
    end
  end
end
