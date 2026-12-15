# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaCompactionBlock < Anthropic::Internal::Type::BaseModel
        # @!attribute content
        #   The summary text, or null when no summary was produced. Never null on a block
        #   that carries a `signature`.
        #
        #   @return [String, nil]
        required :content, String, nil?: true

        # @!attribute encrypted_content
        #   Opaque metadata from prior compaction, to be round-tripped verbatim
        #
        #   @return [String, nil]
        required :encrypted_content, String, nil?: true

        # @!attribute type
        #
        #   @return [Symbol, :compaction]
        required :type, const: :compaction

        # @!attribute signature
        #   Signature over the summary, to be sent back with the block verbatim
        #
        #   @return [String, nil]
        optional :signature, String, nil?: true

        # @!attribute tool_changes
        #   Under compact-2026-09-04, the `tool_addition` and `tool_removal` blocks that
        #   take the request's `tools` to the tool set in effect when the summarized
        #   messages end. Absent, never `[]`, when those messages held no tool block or the
        #   server did not record the changes. The request's `tools` then apply after the
        #   summary, and a caller that still needs the changes sends them itself in a
        #   `role: "system"` message after the block. Send the block back unchanged. `null`
        #   and `[]` sent back mean absent.
        #
        #   @return [Array<Anthropic::Models::Beta::BetaResponseToolAdditionBlock, Anthropic::Models::Beta::BetaResponseToolRemovalBlock>, nil]
        optional :tool_changes,
                 -> {
                   Anthropic::Internal::Type::ArrayOf[union: Anthropic::Beta::BetaCompactionBlock::ToolChange]
                 },
                 nil?: true

        # @!method initialize(content:, encrypted_content:, signature: nil, tool_changes: nil, type: :compaction)
        #   A summary that stands in for the messages it summarizes.
        #
        #   A block that carries a `signature` (the compact-2026-09-04 beta) never has null
        #   content. A block without a `signature` has null content when no summary was
        #   produced. A block with null content can be sent back as returned, and the server
        #   ignores it.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaCompactionBlock} for more details.
        #
        #   @param content [String, nil] The summary text, or null when no summary was produced.
        #
        #   @param encrypted_content [String, nil] Opaque metadata from prior compaction, to be round-tripped verbatim
        #
        #   @param signature [String, nil] Signature over the summary, to be sent back with the block verbatim
        #
        #   @param tool_changes [Array<Anthropic::Models::Beta::BetaResponseToolAdditionBlock, Anthropic::Models::Beta::BetaResponseToolRemovalBlock>, nil] Under compact-2026-09-04, the `tool_addition` and `tool_removal` blocks that…
        #
        #   @param type [Symbol, :compaction]

        module ToolChange
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # An entry of a `compaction` block's `tool_changes`: a tool the
          # compacted range made available, as a reference to a `tools` entry or
          # MCP toolset, or as the tool definition in effect at the end of the
          # range, by value. Send it back unchanged.
          variant :tool_addition, -> { Anthropic::Beta::BetaResponseToolAdditionBlock }

          # An entry of a `compaction` block's `tool_changes`: a tool of the
          # request's `tools` (or an MCP tool or toolset) that the compacted range
          # withdrew. Send it back unchanged.
          variant :tool_removal, -> { Anthropic::Beta::BetaResponseToolRemovalBlock }

          module Type
            extend Anthropic::Internal::Type::Enum

            TOOL_ADDITION = :tool_addition
            TOOL_REMOVAL = :tool_removal

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::BetaResponseToolAdditionBlock, Anthropic::Models::Beta::BetaResponseToolRemovalBlock)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::BetaCompactionBlock::ToolChange} for more details.
          #
          # @param type [Symbol, Anthropic::Models::Beta::BetaCompactionBlock::ToolChange::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [Anthropic::Models::Beta::BetaResponseToolChangeToolReference, Anthropic::Models::Beta::BetaResponseToolChangeMCPToolReference, Anthropic::Models::Beta::BetaResponseToolChangeMCPToolsetReference, Anthropic::Models::Beta::BetaToolChangeToolDefinition, Anthropic::Models::Beta::BetaResponseToolChangeToolReference, Anthropic::Models::Beta::BetaResponseToolChangeMCPToolReference, Anthropic::Models::Beta::BetaResponseToolChangeMCPToolsetReference] :tool The tool made available: a reference to a `tools` entry or MCP toolset, or a…
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::BetaResponseToolAdditionBlock, Anthropic::Models::Beta::BetaResponseToolRemovalBlock]
          def self.new(type:, **args)
            case type.to_sym
            when :tool_addition
              Anthropic::Beta::BetaResponseToolAdditionBlock.new(**args)
            when :tool_removal
              Anthropic::Beta::BetaResponseToolRemovalBlock.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end

    BetaCompactionBlock = Beta::BetaCompactionBlock
  end
end
