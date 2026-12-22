# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module BetaIncompleteContentBlock
        extend Anthropic::Internal::Type::Union

        discriminator :type

        variant :incomplete_text, -> { Anthropic::Beta::BetaIncompleteTextBlock }

        variant :incomplete_thinking, -> { Anthropic::Beta::BetaIncompleteThinkingBlock }

        variant :incomplete_tool_use, -> { Anthropic::Beta::BetaIncompleteToolUseBlock }

        variant :incomplete_server_tool_use, -> { Anthropic::Beta::BetaIncompleteServerToolUseBlock }

        variant :incomplete_mcp_tool_use, -> { Anthropic::Beta::BetaIncompleteMCPToolUseBlock }

        module Type
          extend Anthropic::Internal::Type::Enum

          INCOMPLETE_TEXT = :incomplete_text
          INCOMPLETE_THINKING = :incomplete_thinking
          INCOMPLETE_TOOL_USE = :incomplete_tool_use
          INCOMPLETE_SERVER_TOOL_USE = :incomplete_server_tool_use
          INCOMPLETE_MCP_TOOL_USE = :incomplete_mcp_tool_use

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaIncompleteTextBlock, Anthropic::Models::Beta::BetaIncompleteThinkingBlock, Anthropic::Models::Beta::BetaIncompleteToolUseBlock, Anthropic::Models::Beta::BetaIncompleteServerToolUseBlock, Anthropic::Models::Beta::BetaIncompleteMCPToolUseBlock)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::BetaIncompleteContentBlock} for more details.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaIncompleteContentBlock::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [Array<Anthropic::Models::Beta::BetaCitationCharLocation, Anthropic::Models::Beta::BetaCitationPageLocation, Anthropic::Models::Beta::BetaCitationContentBlockLocation, Anthropic::Models::Beta::BetaCitationsWebSearchResultLocation, Anthropic::Models::Beta::BetaCitationSearchResultLocation>, nil] :citations
        #
        #   @option args [String] :text
        #
        #   @option args [String] :thinking
        #
        #   @option args [String] :name
        #
        #   @option args [String] :partial_json The input so far. It can be empty, and it can be invalid JSON.
        #
        #   @option args [String] :tool_use_id
        #
        #   @option args [String, nil] :toolset_name
        #
        #   @option args [Anthropic::Models::Beta::BetaDirectCaller, Anthropic::Models::Beta::BetaServerToolCaller, Anthropic::Models::Beta::BetaServerToolCaller20260120] :caller_ Which party invoked the tool call: the model directly, or a server tool on its…
        #
        #   @option args [String] :server_name
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaIncompleteTextBlock, Anthropic::Models::Beta::BetaIncompleteThinkingBlock, Anthropic::Models::Beta::BetaIncompleteToolUseBlock, Anthropic::Models::Beta::BetaIncompleteServerToolUseBlock, Anthropic::Models::Beta::BetaIncompleteMCPToolUseBlock]
        def self.new(type:, **args)
          case type.to_sym
          when :incomplete_text
            Anthropic::Beta::BetaIncompleteTextBlock.new(**args)
          when :incomplete_thinking
            Anthropic::Beta::BetaIncompleteThinkingBlock.new(**args)
          when :incomplete_tool_use
            Anthropic::Beta::BetaIncompleteToolUseBlock.new(**args)
          when :incomplete_server_tool_use
            Anthropic::Beta::BetaIncompleteServerToolUseBlock.new(**args)
          when :incomplete_mcp_tool_use
            Anthropic::Beta::BetaIncompleteMCPToolUseBlock.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaIncompleteContentBlock = Beta::BetaIncompleteContentBlock
  end
end
