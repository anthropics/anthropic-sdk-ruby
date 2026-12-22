# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          class BundleCreateParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::ClaudeTag::BundleCreateParams,
                  Anthropic::Internal::AnyHash
                )
              end

            # The Bundle's name: a single line of up to 200 bytes (UTF-8) that is not blank.
            # Another Bundle can have the same name.
            sig { returns(String) }
            attr_accessor :display_name

            # What the Bundle is for, up to 2,000 bytes (UTF-8). Leading and trailing white
            # space is removed. If null or blank, the Bundle has no description.
            sig { returns(T.nilable(String)) }
            attr_accessor :description

            # Instructions for Claude, up to 10,000 bytes (UTF-8), added to the instructions
            # of every session that can use the Bundle. If null or empty, the Bundle has no
            # instructions.
            sig { returns(T.nilable(String)) }
            attr_accessor :instructions

            # This endpoint is in beta: requests must send
            # `experimental-claude-tag-2026-10-21` in this header.
            sig do
              returns(
                T.nilable(
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
                )
              )
            end
            attr_reader :betas

            sig do
              params(
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              ).void
            end
            attr_writer :betas

            sig do
              params(
                display_name: String,
                description: T.nilable(String),
                instructions: T.nilable(String),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(T.attached_class)
            end
            def self.new(
              # The Bundle's name: a single line of up to 200 bytes (UTF-8) that is not blank.
              # Another Bundle can have the same name.
              display_name:,
              # What the Bundle is for, up to 2,000 bytes (UTF-8). Leading and trailing white
              # space is removed. If null or blank, the Bundle has no description.
              description: nil,
              # Instructions for Claude, up to 10,000 bytes (UTF-8), added to the instructions
              # of every session that can use the Bundle. If null or empty, the Bundle has no
              # instructions.
              instructions: nil,
              # This endpoint is in beta: requests must send
              # `experimental-claude-tag-2026-10-21` in this header.
              betas: nil,
              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  display_name: String,
                  description: T.nilable(String),
                  instructions: T.nilable(String),
                  betas:
                    T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                  request_options: Anthropic::RequestOptions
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
