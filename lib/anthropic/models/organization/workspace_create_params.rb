# frozen_string_literal: true

module Anthropic
  module Models
    module Organization
      # @see Anthropic::Resources::Organization::Workspaces#create
      class WorkspaceCreateParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        # @!attribute name
        #   Name of the Workspace.
        #
        #   @return [String]
        required :name, String

        # @!attribute data_residency
        #   Data residency configuration for the workspace. If omitted, defaults to
        #   `workspace_geo: "us"`, `allowed_inference_geos: "unrestricted"`, and
        #   `default_inference_geo: "global"`.
        #
        #   @return [Anthropic::Models::Organization::DataResidencyCreateConfig, nil]
        optional :data_residency, -> { Anthropic::Organization::DataResidencyCreateConfig }, nil?: true

        # @!attribute display_color
        #   Hex color code representing the Workspace in the Anthropic Console.
        #
        #   @return [String, nil]
        optional :display_color, String, nil?: true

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
        optional :external_key_id, String, nil?: true

        # @!attribute tags
        #   User-defined tags as string key-value pairs. Keys may not begin with
        #   `anthropic`.
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :tags, Anthropic::Internal::Type::HashOf[String], nil?: true

        # @!attribute user_profile_id
        #   ID of a user profile to attach to the Workspace. Every inference request through
        #   the Workspace must then name this user profile; the API rejects a request that
        #   names none or a different one. The user profile can't be replaced or removed
        #   later, and it can't be deleted until every Workspace that has it is archived.
        #
        #   @return [String, nil]
        optional :user_profile_id, String, nil?: true

        # @!method initialize(name:, data_residency: nil, display_color: nil, external_key_id: nil, tags: nil, user_profile_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Organization::WorkspaceCreateParams} for more details.
        #
        #   @param name [String] Name of the Workspace.
        #
        #   @param data_residency [Anthropic::Models::Organization::DataResidencyCreateConfig, nil] Data residency configuration for the workspace. If omitted, defaults to
        #
        #   @param display_color [String, nil] Hex color code representing the Workspace in the Anthropic Console.
        #
        #   @param external_key_id [String, nil] ID of the customer-managed encryption key (CMEK) configuration to use for this
        #
        #   @param tags [Hash{Symbol=>String}, nil] User-defined tags as string key-value pairs. Keys may not begin with `anthropic`
        #
        #   @param user_profile_id [String, nil] ID of a user profile to attach to the Workspace. Every inference request through
        #
        #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
