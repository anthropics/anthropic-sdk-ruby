# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          # An answer to an MCP server's request.
          module BetaManagedAgentsBedrockMCPElicitationResponse
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationAccept,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationDecline,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationCancel
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationResponse::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ACCEPT =
                T.let(
                  :accept,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationResponse::Type::TaggedSymbol
                )
              DECLINE =
                T.let(
                  :decline,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationResponse::Type::TaggedSymbol
                )
              CANCEL =
                T.let(
                  :cancel,
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationResponse::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationResponse::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationResponse::Variants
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
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationResponse::Type::OrSymbol
              ).returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockMCPElicitationResponse::Variants
              )
            end
            def self.new(type:)
            end
          end
        end
      end
    end
  end
end
