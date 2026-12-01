# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionListItemUsage < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemUsage,
                Anthropic::Internal::AnyHash
              )
            end

          # Total input tokens consumed across all turns.
          sig { returns(T.nilable(Integer)) }
          attr_reader :input_tokens

          sig { params(input_tokens: Integer).void }
          attr_writer :input_tokens

          # Total output tokens generated across all turns.
          sig { returns(T.nilable(Integer)) }
          attr_reader :output_tokens

          sig { params(output_tokens: Integer).void }
          attr_writer :output_tokens

          # Cumulative token usage for a `session` in the list of sessions on Amazon
          # Bedrock: the input and output token counts only. Retrieve the session to read
          # the other counts.
          sig do
            params(input_tokens: Integer, output_tokens: Integer).returns(
              T.attached_class
            )
          end
          def self.new(
            # Total input tokens consumed across all turns.
            input_tokens: nil,
            # Total output tokens generated across all turns.
            output_tokens: nil
          )
          end

          sig do
            override.returns({ input_tokens: Integer, output_tokens: Integer })
          end
          def to_hash
          end
        end
      end
    end
  end
end
