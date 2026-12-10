# typed: strong

module Anthropic
  module Models
    BetaDreamError = Beta::BetaDreamError

    module Beta
      # @deprecated BetaDreamError has been renamed to BetaDreamErrorObject
      BetaDreamError = Anthropic::Models::Beta::BetaDreamErrorObject
    end
  end
end
