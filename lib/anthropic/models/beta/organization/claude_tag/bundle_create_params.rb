# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          # @see Anthropic::Resources::Beta::Organization::ClaudeTag::Bundles#create
          class BundleCreateParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute display_name
            #   The Bundle's name: a single line of up to 200 bytes (UTF-8) that is not blank.
            #   Another Bundle can have the same name.
            #
            #   @return [String]
            required :display_name, String

            # @!attribute description
            #   What the Bundle is for, up to 2,000 bytes (UTF-8). Leading and trailing white
            #   space is removed. If null or blank, the Bundle has no description.
            #
            #   @return [String, nil]
            optional :description, String, nil?: true

            # @!attribute instructions
            #   Instructions for Claude, up to 10,000 bytes (UTF-8), added to the instructions
            #   of every session that can use the Bundle. If null or empty, the Bundle has no
            #   instructions.
            #
            #   @return [String, nil]
            optional :instructions, String, nil?: true

            # @!attribute betas
            #   This endpoint is in beta: requests must send
            #   `experimental-claude-tag-2026-10-21` in this header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(display_name:, description: nil, instructions: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::ClaudeTag::BundleCreateParams} for more
            #   details.
            #
            #   @param display_name [String] The Bundle's name: a single line of up to 200 bytes (UTF-8) that is not blank.
            #
            #   @param description [String, nil] What the Bundle is for, up to 2,000 bytes (UTF-8).
            #
            #   @param instructions [String, nil] Instructions for Claude, up to 10,000 bytes (UTF-8), added to the instructions…
            #
            #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send…
            #
            #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
