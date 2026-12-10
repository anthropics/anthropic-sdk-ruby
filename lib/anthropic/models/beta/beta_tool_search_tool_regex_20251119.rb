# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaToolSearchToolRegex20251119 < Anthropic::Internal::Type::BaseModel
        # @!attribute name
        #   Name of the tool.
        #
        #   This is how the tool will be called by the model and in `tool_use` blocks.
        #
        #   @return [Symbol, :tool_search_tool_regex]
        required :name, const: :tool_search_tool_regex

        # @!attribute type
        #
        #   @return [Symbol, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119::Type]
        required :type, enum: -> { Anthropic::Beta::BetaToolSearchToolRegex20251119::Type }

        # @!attribute allowed_callers
        #
        #   @return [Array<Symbol, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119::AllowedCaller>, nil]
        optional :allowed_callers,
                 -> {
                   Anthropic::Internal::Type::ArrayOf[
                     enum: Anthropic::Beta::BetaToolSearchToolRegex20251119::AllowedCaller
                   ]
                 }

        # @!attribute cache_control
        #   Create a cache control breakpoint at this content block.
        #
        #   @return [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil]
        optional :cache_control, -> { Anthropic::Beta::BetaCacheControlEphemeral }, nil?: true

        # @!attribute defer_loading
        #   If true, tool will not be included in initial system prompt. Only loaded when
        #   returned via tool_reference from tool search.
        #
        #   @return [Boolean, nil]
        optional :defer_loading, Anthropic::Internal::Type::Boolean

        # @!attribute strict
        #   When true, guarantees schema validation on tool names and inputs
        #
        #   @return [Boolean, nil]
        optional :strict, Anthropic::Internal::Type::Boolean

        # @!method initialize(type:, allowed_callers: nil, cache_control: nil, defer_loading: nil, strict: nil, name: :tool_search_tool_regex)
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaToolSearchToolRegex20251119} for more details.
        #
        #   @param type [Symbol, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119::Type]
        #
        #   @param allowed_callers [Array<Symbol, Anthropic::Models::Beta::BetaToolSearchToolRegex20251119::AllowedCaller>]
        #
        #   @param cache_control [Anthropic::Models::Beta::BetaCacheControlEphemeral, nil] Create a cache control breakpoint at this content block.
        #
        #   @param defer_loading [Boolean] If true, tool will not be included in initial system prompt. Only loaded when re
        #
        #   @param strict [Boolean] When true, guarantees schema validation on tool names and inputs
        #
        #   @param name [Symbol, :tool_search_tool_regex] Name of the tool.

        # @see Anthropic::Models::Beta::BetaToolSearchToolRegex20251119#type
        module Type
          extend Anthropic::Internal::Type::Enum

          TOOL_SEARCH_TOOL_REGEX_20251119 = :tool_search_tool_regex_20251119
          TOOL_SEARCH_TOOL_REGEX = :tool_search_tool_regex

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Specifies who can invoke a tool.
        #
        # Values: direct: The model can call this tool directly. code_execution_20250825:
        # The tool can be called from the code execution environment (v1).
        # code_execution_20260120: The tool can be called from the code execution
        # environment (v2 with persistence). code_execution_20260521: The tool can be
        # called from the code execution environment (v2 with persistence).
        module AllowedCaller
          extend Anthropic::Internal::Type::Enum

          DIRECT = :direct
          CODE_EXECUTION_20250825 = :code_execution_20250825
          CODE_EXECUTION_20260120 = :code_execution_20260120
          CODE_EXECUTION_20260521 = :code_execution_20260521

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    BetaToolSearchToolRegex20251119 = Beta::BetaToolSearchToolRegex20251119
  end
end
