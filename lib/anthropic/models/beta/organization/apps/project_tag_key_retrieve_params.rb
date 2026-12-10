# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # @see Anthropic::Resources::Beta::Organization::Apps::ProjectTagKeys#retrieve
          class ProjectTagKeyRetrieveParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute project_tag_key_id
            #   ID of the tag key (prefixed `tkey_`).
            #
            #   @return [String]
            required :project_tag_key_id, String

            # @!attribute betas
            #   This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in
            #   this header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(project_tag_key_id:, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::Apps::ProjectTagKeyRetrieveParams} for
            #   more details.
            #
            #   @param project_tag_key_id [String] ID of the tag key (prefixed `tkey_`).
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
