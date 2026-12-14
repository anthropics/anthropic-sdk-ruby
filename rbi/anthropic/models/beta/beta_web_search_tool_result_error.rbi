# typed: strong

module Anthropic
  module Models
    BetaWebSearchToolResultError = Beta::BetaWebSearchToolResultError

    module Beta
      # @deprecated BetaWebSearchToolResultError has been renamed to
      # BetaWebSearchToolResultErrorObject
      BetaWebSearchToolResultError =
        Anthropic::Models::Beta::BetaWebSearchToolResultErrorObject
    end
  end
end
