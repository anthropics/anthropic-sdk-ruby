# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module UserProfiles
        # @see Anthropic::Resources::Beta::UserProfiles::EligibilityLists#list
        class EligibilityListListParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute policy
          #   The policy attestation key that names the list. A value that names no list
          #   returns no versions.
          #
          #   @return [String]
          required :policy, String

          # @!attribute limit
          #   The maximum number of versions to return, from 1 to 1000. Defaults to 20.
          #
          #   @return [Integer, nil]
          optional :limit, Integer

          # @!attribute page
          #   The cursor for the page to return, taken from `next_page` in a previous
          #   response.
          #
          #   Leave it out to get the first page.
          #
          #   @return [String, nil]
          optional :page, String

          # @!attribute betas
          #   This endpoint is in beta: requests must send
          #   `platform-efs-attestation-2026-11-05` in this header.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!attribute workspace_id
          #   Optional header to select the Workspace for this request. The value is a
          #   Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
          #
          #   Only needed for credentials that can act on more than one Workspace. A
          #   credential that belongs to a specific Workspace may omit it; if sent, it must
          #   match that Workspace.
          #
          #   @return [String, nil]
          optional :workspace_id, String

          # @!method initialize(policy:, limit: nil, page: nil, betas: nil, workspace_id: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::UserProfiles::EligibilityListListParams} for more
          #   details.
          #
          #   @param policy [String] The policy attestation key that names the list. A value that names no list retur
          #
          #   @param limit [Integer] The maximum number of versions to return, from 1 to 1000. Defaults to 20.
          #
          #   @param page [String] The cursor for the page to return, taken from `next_page` in a previous response
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send
          #
          #   @param workspace_id [String] Optional header to select the Workspace for this request. The value is a Workspa
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
