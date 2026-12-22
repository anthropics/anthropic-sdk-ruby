# typed: strong

module Anthropic
  module Models
    BetaIncompleteMCPToolUseBlock = Beta::BetaIncompleteMCPToolUseBlock

    module Beta
      class BetaIncompleteMCPToolUseBlock < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaIncompleteMCPToolUseBlock,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :name

        # The input so far. It can be empty, and it can be invalid JSON.
        sig { returns(String) }
        attr_accessor :partial_json

        sig { returns(String) }
        attr_accessor :server_name

        sig { returns(String) }
        attr_accessor :tool_use_id

        sig { returns(Symbol) }
        attr_accessor :type

        sig do
          params(
            name: String,
            partial_json: String,
            server_name: String,
            tool_use_id: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          name:,
          # The input so far. It can be empty, and it can be invalid JSON.
          partial_json:,
          server_name:,
          tool_use_id:,
          type: :incomplete_mcp_tool_use
        )
        end

        sig do
          override.returns(
            {
              name: String,
              partial_json: String,
              server_name: String,
              tool_use_id: String,
              type: Symbol
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
