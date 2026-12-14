# typed: strong

module Anthropic
  module Models
    BetaAdvisorToolResultError = Beta::BetaAdvisorToolResultError

    module Beta
      # @deprecated BetaAdvisorToolResultError has been renamed to BetaAdvisorToolResultErrorObject
      BetaAdvisorToolResultError =
        Anthropic::Models::Beta::BetaAdvisorToolResultErrorObject
    end
  end
end
