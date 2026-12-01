# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockImageBlock < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockImageBlock,
                  Anthropic::Internal::AnyHash
                )
              end

            # The source of the image data.
            sig do
              returns(
                Anthropic::Beta::Sessions::BetaManagedAgentsBase64ImageSource
              )
            end
            attr_reader :source

            sig do
              params(
                source:
                  Anthropic::Beta::Sessions::BetaManagedAgentsBase64ImageSource::OrHash
              ).void
            end
            attr_writer :source

            sig { returns(Symbol) }
            attr_accessor :type

            # Image content, specified directly as base64 data. Amazon Bedrock does not take
            # an image by URL or by file ID.
            sig do
              params(
                source:
                  Anthropic::Beta::Sessions::BetaManagedAgentsBase64ImageSource::OrHash,
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # The source of the image data.
              source:,
              type: :image
            )
            end

            sig do
              override.returns(
                {
                  source:
                    Anthropic::Beta::Sessions::BetaManagedAgentsBase64ImageSource,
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
  end
end
