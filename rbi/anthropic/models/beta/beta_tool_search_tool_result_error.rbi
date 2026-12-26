# typed: strong

module Anthropic
  module Models
    BetaToolSearchToolResultError = Beta::BetaToolSearchToolResultError

    module Beta
      # @deprecated BetaToolSearchToolResultError has been renamed to
      # BetaToolSearchToolResultErrorObject
      BetaToolSearchToolResultError =
        Anthropic::Models::Beta::BetaToolSearchToolResultErrorObject
    end
  end
end
