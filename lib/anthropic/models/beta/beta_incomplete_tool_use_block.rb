# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaIncompleteToolUseBlock < Anthropic::Internal::Type::BaseModel
        # @!attribute name
        #
        #   @return [String]
        required :name, String

        # @!attribute partial_json
        #   The input so far. It can be empty, and it can be invalid JSON.
        #
        #   @return [String]
        required :partial_json, String

        # @!attribute tool_use_id
        #
        #   @return [String]
        required :tool_use_id, String

        # @!attribute toolset_name
        #
        #   @return [String, nil]
        required :toolset_name, String, nil?: true

        # @!attribute type
        #
        #   @return [Symbol, :incomplete_tool_use]
        required :type, const: :incomplete_tool_use

        # @!attribute caller_
        #   Which party invoked the tool call: the model directly, or a server tool on its
        #   behalf.
        #
        #   @return [Anthropic::Models::Beta::BetaDirectCaller, Anthropic::Models::Beta::BetaServerToolCaller, Anthropic::Models::Beta::BetaServerToolCaller20260120, nil]
        optional :caller_, union: -> { Anthropic::Beta::BetaToolUseCaller }, api_name: :caller

        # @!method initialize(name:, partial_json:, tool_use_id:, toolset_name:, caller_: nil, type: :incomplete_tool_use)
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaIncompleteToolUseBlock} for more details.
        #
        #   @param name [String]
        #
        #   @param partial_json [String] The input so far. It can be empty, and it can be invalid JSON.
        #
        #   @param tool_use_id [String]
        #
        #   @param toolset_name [String, nil]
        #
        #   @param caller_ [Anthropic::Models::Beta::BetaDirectCaller, Anthropic::Models::Beta::BetaServerToolCaller, Anthropic::Models::Beta::BetaServerToolCaller20260120] Which party invoked the tool call: the model directly, or a server tool on its…
        #
        #   @param type [Symbol, :incomplete_tool_use]
      end
    end

    BetaIncompleteToolUseBlock = Beta::BetaIncompleteToolUseBlock
  end
end
