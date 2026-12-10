# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          # @see Anthropic::Resources::Beta::Organization::Apps::ProjectTagKeys#list
          class ProjectTagKeyListParams < Anthropic::Internal::Type::BaseModel
            extend Anthropic::Internal::Type::RequestParameters::Converter
            include Anthropic::Internal::Type::RequestParameters

            # @!attribute include_archived
            #   Whether to include archived tag keys. Defaults to `false`.
            #
            #   @return [Boolean, nil]
            optional :include_archived, Anthropic::Internal::Type::Boolean

            # @!attribute limit
            #   Number of items to return per page.
            #
            #   Defaults to `20`. Ranges from `1` to `1000`.
            #
            #   @return [Integer, nil]
            optional :limit, Integer

            # @!attribute page
            #   Cursor from the previous response's `next_page`. Send it with the same
            #   `include_archived` as that request. Otherwise, the request returns `400`.
            #
            #   @return [String, nil]
            optional :page, String, nil?: true

            # @!attribute betas
            #   This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in
            #   this header.
            #
            #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
            optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

            # @!method initialize(include_archived: nil, limit: nil, page: nil, betas: nil, request_options: {})
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Organization::Apps::ProjectTagKeyListParams} for more
            #   details.
            #
            #   @param include_archived [Boolean] Whether to include archived tag keys. Defaults to `false`.
            #
            #   @param limit [Integer] Number of items to return per page.
            #
            #   @param page [String, nil] Cursor from the previous response's `next_page`. Send it with the same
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
