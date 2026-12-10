# typed: strong

module Anthropic
  module Models
    BetaBashCodeExecutionToolResultError =
      Beta::BetaBashCodeExecutionToolResultError

    module Beta
      # @deprecated BetaBashCodeExecutionToolResultError has been renamed to
      # BetaBashCodeExecutionToolResultErrorObject
      BetaBashCodeExecutionToolResultError =
        Anthropic::Models::Beta::BetaBashCodeExecutionToolResultErrorObject
    end
  end
end
