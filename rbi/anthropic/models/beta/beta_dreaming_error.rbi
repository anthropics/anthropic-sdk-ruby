# typed: strong

module Anthropic
  module Models
    BetaDreamingError = Beta::BetaDreamingError

    module Beta
      # @deprecated BetaDreamingError has been renamed to BetaDreamingErrorObject
      BetaDreamingError = Anthropic::Models::Beta::BetaDreamingErrorObject
    end
  end
end
