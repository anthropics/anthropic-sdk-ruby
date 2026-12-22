# typed: strong

module Anthropic
  module Models
    BetaIncompleteToolUseBlock = Beta::BetaIncompleteToolUseBlock

    module Beta
      class BetaIncompleteToolUseBlock < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaIncompleteToolUseBlock,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :name

        # The input so far. It can be empty, and it can be invalid JSON.
        sig { returns(String) }
        attr_accessor :partial_json

        sig { returns(String) }
        attr_accessor :tool_use_id

        sig { returns(T.nilable(String)) }
        attr_accessor :toolset_name

        sig { returns(Symbol) }
        attr_accessor :type

        # Which party invoked the tool call: the model directly, or a server tool on its
        # behalf.
        sig { returns(T.nilable(Anthropic::Beta::BetaToolUseCaller::Variants)) }
        attr_reader :caller_

        sig do
          params(
            caller_:
              T.any(
                Anthropic::Beta::BetaDirectCaller::OrHash,
                Anthropic::Beta::BetaServerToolCaller::OrHash,
                Anthropic::Beta::BetaServerToolCaller20260120::OrHash
              )
          ).void
        end
        attr_writer :caller_

        sig do
          params(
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
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          name:,
          # The input so far. It can be empty, and it can be invalid JSON.
          partial_json:,
          tool_use_id:,
          toolset_name:,
          # Which party invoked the tool call: the model directly, or a server tool on its
          # behalf.
          caller_: nil,
          type: :incomplete_tool_use
        )
        end

        sig do
          override.returns(
            {
              name: String,
              partial_json: String,
              tool_use_id: String,
              toolset_name: T.nilable(String),
              type: Symbol,
              caller_: Anthropic::Beta::BetaToolUseCaller::Variants
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
