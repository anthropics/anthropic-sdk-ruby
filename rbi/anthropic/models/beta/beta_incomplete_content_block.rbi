# typed: strong

module Anthropic
  module Models
    BetaIncompleteContentBlock = Beta::BetaIncompleteContentBlock

    module Beta
      module BetaIncompleteContentBlock
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaIncompleteTextBlock,
              Anthropic::Beta::BetaIncompleteThinkingBlock,
              Anthropic::Beta::BetaIncompleteToolUseBlock,
              Anthropic::Beta::BetaIncompleteServerToolUseBlock,
              Anthropic::Beta::BetaIncompleteMCPToolUseBlock
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Beta::BetaIncompleteContentBlock::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          INCOMPLETE_TEXT =
            T.let(
              :incomplete_text,
              Anthropic::Beta::BetaIncompleteContentBlock::Type::TaggedSymbol
            )
          INCOMPLETE_THINKING =
            T.let(
              :incomplete_thinking,
              Anthropic::Beta::BetaIncompleteContentBlock::Type::TaggedSymbol
            )
          INCOMPLETE_TOOL_USE =
            T.let(
              :incomplete_tool_use,
              Anthropic::Beta::BetaIncompleteContentBlock::Type::TaggedSymbol
            )
          INCOMPLETE_SERVER_TOOL_USE =
            T.let(
              :incomplete_server_tool_use,
              Anthropic::Beta::BetaIncompleteContentBlock::Type::TaggedSymbol
            )
          INCOMPLETE_MCP_TOOL_USE =
            T.let(
              :incomplete_mcp_tool_use,
              Anthropic::Beta::BetaIncompleteContentBlock::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaIncompleteContentBlock::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[Anthropic::Beta::BetaIncompleteContentBlock::Variants]
          )
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type: Anthropic::Beta::BetaIncompleteContentBlock::Type::OrSymbol,
            citations:
              T.nilable(
                T::Array[
                  T.any(
                    Anthropic::Beta::BetaCitationCharLocation::OrHash,
                    Anthropic::Beta::BetaCitationPageLocation::OrHash,
                    Anthropic::Beta::BetaCitationContentBlockLocation::OrHash,
                    Anthropic::Beta::BetaCitationsWebSearchResultLocation::OrHash,
                    Anthropic::Beta::BetaCitationSearchResultLocation::OrHash
                  )
                ]
              ),
            text: String,
            thinking: String,
            name: String,
            partial_json: String,
            tool_use_id: String,
            toolset_name: T.nilable(String),
            caller_:
              T.any(
                Anthropic::Beta::BetaDirectCaller::OrHash,
                Anthropic::Beta::BetaServerToolCaller::OrHash,
                Anthropic::Beta::BetaServerToolCaller20260120::OrHash
              ),
            server_name: String
          ).returns(Anthropic::Beta::BetaIncompleteContentBlock::Variants)
        end
        def self.new(
          type:,
          citations: nil,
          text: nil,
          thinking: nil,
          name: nil,
          # The input so far. It can be empty, and it can be invalid JSON.
          partial_json: nil,
          tool_use_id: nil,
          toolset_name: nil,
          # Which party invoked the tool call: the model directly, or a server tool on its
          # behalf.
          caller_: nil,
          server_name: nil
        )
        end
      end
    end
  end
end
