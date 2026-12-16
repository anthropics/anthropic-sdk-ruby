# typed: strong

module Anthropic
  module Models
    BetaCompactionBlock = Beta::BetaCompactionBlock

    module Beta
      class BetaCompactionBlock < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaCompactionBlock,
              Anthropic::Internal::AnyHash
            )
          end

        # The summary text, or null when no summary was produced. Never null on a block
        # that carries a `signature`.
        sig { returns(T.nilable(String)) }
        attr_accessor :content

        # Opaque metadata from prior compaction, to be round-tripped verbatim
        sig { returns(T.nilable(String)) }
        attr_accessor :encrypted_content

        sig { returns(Symbol) }
        attr_accessor :type

        # Signature over the summary, to be sent back with the block verbatim
        sig { returns(T.nilable(String)) }
        attr_accessor :signature

        # Under compact-2026-09-04, the `tool_addition` and `tool_removal` blocks that
        # take the request's `tools` to the tool set in effect when the summarized
        # messages end. Absent, never `[]`, when those messages held no tool block or the
        # server did not record the changes. The request's `tools` then apply after the
        # summary, and a caller that still needs the changes sends them itself in a
        # `role: "system"` message after the block. Send the block back unchanged. `null`
        # and `[]` sent back mean absent.
        sig do
          returns(
            T.nilable(
              T::Array[
                Anthropic::Beta::BetaCompactionBlock::ToolChange::Variants
              ]
            )
          )
        end
        attr_accessor :tool_changes

        # A summary that stands in for the messages it summarizes.
        #
        # A block that carries a `signature` (the compact-2026-09-04 beta) never has null
        # content. A block without a `signature` has null content when no summary was
        # produced. A block with null content can be sent back as returned, and the server
        # ignores it.
        sig do
          params(
            content: T.nilable(String),
            encrypted_content: T.nilable(String),
            signature: T.nilable(String),
            tool_changes:
              T.nilable(
                T::Array[
                  T.any(
                    Anthropic::Beta::BetaResponseToolAdditionBlock::OrHash,
                    Anthropic::Beta::BetaResponseToolRemovalBlock::OrHash
                  )
                ]
              ),
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The summary text, or null when no summary was produced. Never null on a block
          # that carries a `signature`.
          content:,
          # Opaque metadata from prior compaction, to be round-tripped verbatim
          encrypted_content:,
          # Signature over the summary, to be sent back with the block verbatim
          signature: nil,
          # Under compact-2026-09-04, the `tool_addition` and `tool_removal` blocks that
          # take the request's `tools` to the tool set in effect when the summarized
          # messages end. Absent, never `[]`, when those messages held no tool block or the
          # server did not record the changes. The request's `tools` then apply after the
          # summary, and a caller that still needs the changes sends them itself in a
          # `role: "system"` message after the block. Send the block back unchanged. `null`
          # and `[]` sent back mean absent.
          tool_changes: nil,
          type: :compaction
        )
        end

        sig do
          override.returns(
            {
              content: T.nilable(String),
              encrypted_content: T.nilable(String),
              type: Symbol,
              signature: T.nilable(String),
              tool_changes:
                T.nilable(
                  T::Array[
                    Anthropic::Beta::BetaCompactionBlock::ToolChange::Variants
                  ]
                )
            }
          )
        end
        def to_hash
        end

        module ToolChange
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::BetaResponseToolAdditionBlock,
                Anthropic::Beta::BetaResponseToolRemovalBlock
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::BetaCompactionBlock::ToolChange::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TOOL_ADDITION =
              T.let(
                :tool_addition,
                Anthropic::Beta::BetaCompactionBlock::ToolChange::Type::TaggedSymbol
              )
            TOOL_REMOVAL =
              T.let(
                :tool_removal,
                Anthropic::Beta::BetaCompactionBlock::ToolChange::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::BetaCompactionBlock::ToolChange::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaCompactionBlock::ToolChange::Variants
              ]
            )
          end
          def self.variants
          end

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          sig do
            params(
              type:
                Anthropic::Beta::BetaCompactionBlock::ToolChange::Type::OrSymbol,
              tool:
                T.any(
                  T.any(
                    Anthropic::Beta::BetaResponseToolChangeToolReference::OrHash,
                    Anthropic::Beta::BetaResponseToolChangeMCPToolReference::OrHash,
                    Anthropic::Beta::BetaResponseToolChangeMCPToolsetReference::OrHash,
                    Anthropic::Beta::BetaToolChangeToolDefinition::OrHash
                  ),
                  T.any(
                    Anthropic::Beta::BetaResponseToolChangeToolReference::OrHash,
                    Anthropic::Beta::BetaResponseToolChangeMCPToolReference::OrHash,
                    Anthropic::Beta::BetaResponseToolChangeMCPToolsetReference::OrHash
                  )
                )
            ).returns(
              Anthropic::Beta::BetaCompactionBlock::ToolChange::Variants
            )
          end
          def self.new(
            type:,
            # The tool made available: a reference to a `tools` entry or MCP toolset, or a
            # `tool_definition` carrying the definition by value.
            tool:
          )
          end
        end
      end
    end
  end
end
