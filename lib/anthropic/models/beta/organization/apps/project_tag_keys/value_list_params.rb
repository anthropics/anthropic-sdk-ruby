# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          module ProjectTagKeys
            # @see Anthropic::Resources::Beta::Organization::Apps::ProjectTagKeys::Values#list
            class ValueListParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              # @!attribute project_tag_key_id
              #   ID of the tag key (prefixed `tkey_`).
              #
              #   @return [String]
              required :project_tag_key_id, String

              # @!attribute include_archived
              #   Whether to include archived values. Defaults to `false`.
              #
              #   @return [Boolean, nil]
              optional :include_archived, Anthropic::Internal::Type::Boolean

              # @!attribute limit
              #   Number of items to return per page.
              #
              #   Defaults to `20`. Ranges from `1` to `100`.
              #
              #   @return [Integer, nil]
              optional :limit, Integer

              # @!attribute page
              #   Cursor from the previous response's `next_page`. Send it with the same
              #   `include_archived` and `prefix` as that request. Otherwise, the request returns
              #   `400`.
              #
              #   @return [String, nil]
              optional :page, String, nil?: true

              # @!attribute prefix
              #   Only return values that begin with this text, ignoring letter case. Must be 1 to
              #   256 characters.
              #
              #   @return [String, nil]
              optional :prefix, String, nil?: true

              # @!attribute betas
              #   This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in
              #   this header.
              #
              #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
              optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

              # @!method initialize(project_tag_key_id:, include_archived: nil, limit: nil, page: nil, prefix: nil, betas: nil, request_options: {})
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::Apps::ProjectTagKeys::ValueListParams}
              #   for more details.
              #
              #   @param project_tag_key_id [String] ID of the tag key (prefixed `tkey_`).
              #
              #   @param include_archived [Boolean] Whether to include archived values. Defaults to `false`.
              #
              #   @param limit [Integer] Number of items to return per page.
              #
              #   @param page [String, nil] Cursor from the previous response's `next_page`. Send it with the same
              #
              #   @param prefix [String, nil] Only return values that begin with this text, ignoring letter case. Must be 1 to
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
