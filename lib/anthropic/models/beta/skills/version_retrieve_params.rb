# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Skills
        # @see Anthropic::Resources::Beta::Skills::Versions#retrieve
        class VersionRetrieveParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute skill_id
          #   Unique identifier for the skill.
          #
          #   The format and length of IDs may change over time.
          #
          #   @return [String]
          required :skill_id, String

          # @!attribute version
          #   Identifies the skill version: a version ID, or the literal `latest` for the
          #   skill's most recent version.
          #
          #   Requests carrying the `skills-2025-10-02` beta header address versions by their
          #   Unix epoch timestamp instead (e.g., "1759178010641129").
          #
          #   @return [String]
          required :version, String

          # @!attribute betas
          #   Optional header to specify the beta version(s) you want to use.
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

          # @!method initialize(skill_id:, version:, betas: nil, workspace_id: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Skills::VersionRetrieveParams} for more details.
          #
          #   @param skill_id [String] Unique identifier for the skill.
          #
          #   @param version [String] Identifies the skill version: a version ID, or the literal `latest` for the…
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Optional header to specify the beta version(s) you want to use.
          #
          #   @param workspace_id [String] Optional header to select the Workspace for this request.
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
