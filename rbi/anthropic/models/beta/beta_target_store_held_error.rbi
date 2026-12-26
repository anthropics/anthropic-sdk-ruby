# typed: strong

module Anthropic
  module Models
    BetaTargetStoreHeldError = Beta::BetaTargetStoreHeldError

    module Beta
      # @deprecated BetaTargetStoreHeldError has been renamed to BetaTargetStoreHeldErrorObject
      BetaTargetStoreHeldError =
        Anthropic::Models::Beta::BetaTargetStoreHeldErrorObject
    end
  end
end
