# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          module Projects
            # @see Anthropic::Resources::Beta::Organization::Apps::Projects::Tags#update
            class TagUpdateParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              # @!attribute claude_project_id
              #   ID of the project. Treat it as an opaque string. These endpoints don't list
              #   projects. To get the ID, see
              #   [Find a project's ID](/docs/en/manage-claude/project-tags#find-a-projects-id).
              #
              #   @return [String]
              required :claude_project_id, String

              # @!attribute tags
              #   Changes to merge into the project's tags, at most 64 tag keys. Each name must
              #   match a tag key's `key` exactly, including letter case. A string of 1 to 256
              #   characters sets or replaces the tag key's value, and `null` removes it. Tag keys
              #   that you don't name keep their values, and `{}` changes nothing.
              #
              #   @return [Hash{Symbol=>String, nil}]
              required :tags, Anthropic::Internal::Type::HashOf[String, nil?: true]

              # @!attribute betas
              #   This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in
              #   this header.
              #
              #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
              optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

              # @!method initialize(claude_project_id:, tags:, betas: nil, request_options: {})
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::Apps::Projects::TagUpdateParams} for
              #   more details.
              #
              #   @param claude_project_id [String] ID of the project. Treat it as an opaque string. These endpoints don't list proj
              #
              #   @param tags [Hash{Symbol=>String, nil}] Changes to merge into the project's tags, at most 64 tag keys. Each name must ma
              #
              #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in thi
              #
              #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
            end
          end
        end
      end
    end
  end
end
