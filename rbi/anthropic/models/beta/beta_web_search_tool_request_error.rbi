# typed: strong

module Anthropic
  module Models
    BetaWebSearchToolRequestError = Beta::BetaWebSearchToolRequestError

    module Beta
      # @deprecated BetaWebSearchToolRequestError has been renamed to
      # BetaWebSearchToolRequestErrorObject
      BetaWebSearchToolRequestError =
        Anthropic::Models::Beta::BetaWebSearchToolRequestErrorObject
    end
  end
end
