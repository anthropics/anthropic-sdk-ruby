# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          module ProjectTagKeys
            # @see Anthropic::Resources::Beta::Organization::Apps::ProjectTagKeys::Values#create
            class ValueCreateParams < Anthropic::Internal::Type::BaseModel
              extend Anthropic::Internal::Type::RequestParameters::Converter
              include Anthropic::Internal::Type::RequestParameters

              # @!attribute project_tag_key_id
              #   ID of the tag key (prefixed `tkey_`).
              #
              #   @return [String]
              required :project_tag_key_id, String

              # @!attribute value
              #   The value to add, 1 to 256 characters. A value that's already on the list,
              #   compared exactly and case-sensitively, is returned unchanged. If it's archived,
              #   it stays archived, so check `archived_at` in the response.
              #
              #   @return [String]
              required :value, String

              # @!attribute betas
              #   This endpoint is in beta: requests must send `ce-project-tags-2026-10-09` in
              #   this header.
              #
              #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
              optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

              # @!method initialize(project_tag_key_id:, value:, betas: nil, request_options: {})
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::Apps::ProjectTagKeys::ValueCreateParams}
              #   for more details.
              #
              #   @param project_tag_key_id [String] ID of the tag key (prefixed `tkey_`).
              #
              #   @param value [String] The value to add, 1 to 256 characters. A value that's already on the list, compa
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
