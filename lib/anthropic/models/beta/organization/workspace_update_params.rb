# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::Workspaces#update
        class WorkspaceUpdateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute workspace_id
          #
          #   @return [String]
          required :workspace_id, String

          # @!attribute data_residency
          #   Data residency configuration for the workspace.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaDataResidencyUpdateConfig, nil]
          optional :data_residency,
                   -> {
                     Anthropic::Beta::Organization::BetaDataResidencyUpdateConfig
                   },
                   nil?: true

          # @!attribute display_color
          #   Hex color code representing the Workspace in the Anthropic Console.
          #
          #   @return [String, nil]
          optional :display_color, String

          # @!attribute external_key_id
          #   ID of the customer-managed encryption key (CMEK) configuration to use for this
          #   Workspace. Setting this field requires CMEK to be enabled for your organization.
          #   When set, data stored for this Workspace is encrypted with the referenced key.
          #   Create key configurations with the External Keys API. On Claude Platform on AWS
          #   the value for an AWS KMS key is the key's ARN, and your organization's own key
          #   must be a single-Region key in the same Region as the Workspace. If that key is
          #   outside the Workspace's AWS account, it can be attached only by updating an
          #   active Workspace. On that platform the key is validated against this Workspace
          #   when it is attached, so a key-policy problem is reported as an error on this
          #   request. This field is write-once: once a key is attached to a Workspace it
          #   cannot be detached or replaced. To rotate key material, rotate the underlying
          #   key on your cloud KMS; the `external_key_id` stays the same.
          #
          #   @return [String, nil]
          optional :external_key_id, String

          # @!attribute inference_data_privacy
          #   Changes to where the Workspace's retained inference data and transcript copies
          #   go, and to whether Anthropic's human review applies. Requires the
          #   `efs-2026-10-01` `anthropic-beta` value. An omitted member is unchanged. Cannot
          #   be null. An Admin API key can't set this field, because it doesn't belong to a
          #   user or a service account. Use an API key that belongs to one, or an OAuth
          #   token.
          #
          #   @return [Anthropic::Models::Beta::Organization::BetaInferenceDataPrivacyUpdateParam, nil]
          optional :inference_data_privacy,
                   -> { Anthropic::Beta::Organization::BetaInferenceDataPrivacyUpdateParam },
                   nil?: true

          # @!attribute name
          #   Name of the Workspace.
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute tags
          #   User-defined tags as string key-value pairs. Keys may not begin with
          #   `anthropic`.
          #
          #   @return [Hash{Symbol=>String, nil}, nil]
          optional :tags, Anthropic::Internal::Type::HashOf[String, nil?: true], nil?: true

          # @!attribute user_profile_id
          #   ID of a user profile to attach to the Workspace. Every inference request through
          #   the Workspace must then name this user profile; the API rejects a request that
          #   names none or a different one. Once set, it can't be replaced or removed
          #   (sending the same ID again changes nothing), and the user profile can't be
          #   deleted until every Workspace that has it is archived. It can't be set on a
          #   Workspace whose External Key isn't bound to this user profile. The default
          #   Workspace can't have a user profile.
          #
          #   @return [String, nil]
          optional :user_profile_id, String

          # @!attribute betas
          #   Optional. Send `efs-2026-10-01` in this header to use this endpoint's beta
          #   features: additional parameters, accepted values and response fields.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!method initialize(workspace_id:, data_residency: nil, display_color: nil, external_key_id: nil, inference_data_privacy: nil, name: nil, tags: nil, user_profile_id: nil, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::WorkspaceUpdateParams} for more details.
          #
          #   @param workspace_id [String]
          #
          #   @param data_residency [Anthropic::Models::Beta::Organization::BetaDataResidencyUpdateConfig, nil] Data residency configuration for the workspace.
          #
          #   @param display_color [String] Hex color code representing the Workspace in the Anthropic Console.
          #
          #   @param external_key_id [String] ID of the customer-managed encryption key (CMEK) configuration to use for this
          #
          #   @param inference_data_privacy [Anthropic::Models::Beta::Organization::BetaInferenceDataPrivacyUpdateParam, nil] Changes to where the Workspace's retained inference data and transcript copies g
          #
          #   @param name [String] Name of the Workspace.
          #
          #   @param tags [Hash{Symbol=>String, nil}, nil] User-defined tags as string key-value pairs. Keys may not begin with `anthropic`
          #
          #   @param user_profile_id [String] ID of a user profile to attach to the Workspace. Every inference request through
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Optional. Send `efs-2026-10-01` in this header to use this endpoint's beta featu
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
