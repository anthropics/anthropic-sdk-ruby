# typed: strong

module Anthropic
  module Models
    BetaCodeExecutionToolResultError = Beta::BetaCodeExecutionToolResultError

    module Beta
      # @deprecated BetaCodeExecutionToolResultError has been renamed to
      # BetaCodeExecutionToolResultErrorObject
      BetaCodeExecutionToolResultError =
        Anthropic::Models::Beta::BetaCodeExecutionToolResultErrorObject
    end
  end
end
