# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module UserProfiles
        # @see Anthropic::Resources::Beta::UserProfiles::EligibilityLists#download
        class EligibilityListDownloadParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute eligibility_list_id
          #   The ID of the version whose file to download (`elst_...`).
          #
          #   @return [String]
          required :eligibility_list_id, String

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

          # @!method initialize(eligibility_list_id:, betas: nil, workspace_id: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::UserProfiles::EligibilityListDownloadParams} for more
          #   details.
          #
          #   @param eligibility_list_id [String] The ID of the version whose file to download (`elst_...`).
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
