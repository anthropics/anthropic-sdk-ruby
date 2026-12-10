# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          module Projects
            # @see Anthropic::Resources::Beta::Organization::Apps::Projects::Tags#retrieve
            class TagRetrieveParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              # @!attribute claude_project_id
              #   ID of the project. Treat it as an opaque string. These endpoints don't list
              #   projects. To get the ID, see
              #   [Find a project's ID](/docs/en/manage-claude/project-tags#find-a-projects-id).
              #
              #   @return [String]
              required :claude_project_id, String

              # @!attribute betas
              #   This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in
              #   this header.
              #
              #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
              optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

              # @!method initialize(claude_project_id:, betas: nil, request_options: {})
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::Apps::Projects::TagRetrieveParams} for
              #   more details.
              #
              #   @param claude_project_id [String] ID of the project. Treat it as an opaque string. These endpoints don't list proj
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
