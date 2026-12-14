# typed: strong

module Anthropic
  module Models
    BetaTextEditorCodeExecutionToolResultError =
      Beta::BetaTextEditorCodeExecutionToolResultError

    module Beta
      # @deprecated BetaTextEditorCodeExecutionToolResultError has been renamed to
      # BetaTextEditorCodeExecutionToolResultErrorObject
      BetaTextEditorCodeExecutionToolResultError =
        Anthropic::Models::Beta::BetaTextEditorCodeExecutionToolResultErrorObject
    end
  end
end
