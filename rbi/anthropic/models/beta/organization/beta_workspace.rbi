# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaWorkspace < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaWorkspace,
                Anthropic::Internal::AnyHash
              )
            end

          # ID of the Workspace.
          sig { returns(String) }
          attr_accessor :id

          # RFC 3339 datetime string indicating when the Workspace was archived, or `null`
          # if the Workspace is not archived.
          sig { returns(T.nilable(Time)) }
          attr_accessor :archived_at

          # Identifier for this Workspace's encryption compartment. When you configure an
          # AWS KMS customer-managed encryption key (CMEK) that isn't bound to a user
          # profile, reference this value in your KMS key-policy condition so the key is
          # scoped to this compartment. On GCP and Azure, Anthropic enforces the compartment
          # binding automatically; you do not need to reference this value in your key
          # configuration. See the CMEK integration guide for the required key
          # configuration; unless your organization is on Claude Platform on AWS, it
          # includes a separate value used during key validation. On Claude Platform on AWS
          # there is no separate validation value: your organization's own key is validated
          # against this Workspace's own value when it is attached, so if its key policy
          # uses the compartment condition, add this value to it before attaching the key.
          sig { returns(String) }
          attr_accessor :compartment_id

          # RFC 3339 datetime string indicating when the Workspace was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # Data residency configuration.
          sig { returns(Anthropic::Beta::Organization::BetaDataResidency) }
          attr_reader :data_residency

          sig do
            params(
              data_residency:
                Anthropic::Beta::Organization::BetaDataResidency::OrHash
            ).void
          end
          attr_writer :data_residency

          # Hex color code representing the Workspace in the Anthropic Console.
          sig { returns(String) }
          attr_accessor :display_color

          # ID of the customer-managed encryption key (CMEK) configuration to use for this
          # Workspace. Setting this field requires CMEK to be enabled for your organization.
          # When set, data stored for this Workspace is encrypted with the referenced key.
          # Create key configurations with the External Keys API. On Claude Platform on AWS
          # the value for an AWS KMS key is the key's ARN, and your organization's own key
          # must be a single-Region key in the same Region as the Workspace. If that key is
          # outside the Workspace's AWS account, it can be attached only by updating an
          # active Workspace. On that platform the key is validated against this Workspace
          # when it is attached, so a key-policy problem is reported as an error on this
          # request. This field is write-once: once a key is attached to a Workspace it
          # cannot be detached or replaced. To rotate key material, rotate the underlying
          # key on your cloud KMS; the `external_key_id` stays the same.
          sig { returns(T.nilable(String)) }
          attr_accessor :external_key_id

          # Name of the Workspace.
          sig { returns(String) }
          attr_accessor :name

          # User-defined tags as string key-value pairs. Keys may not begin with
          # `anthropic`.
          sig { returns(T::Hash[Symbol, String]) }
          attr_accessor :tags

          # Object type.
          #
          # For Workspaces, this is always `"workspace"`.
          sig { returns(Symbol) }
          attr_accessor :type

          # ID of the user profile attached to the Workspace, or null if it has none. Every
          # inference request through a Workspace that has a user profile must name that
          # profile.
          sig { returns(T.nilable(String)) }
          attr_accessor :user_profile_id

          # Where the Workspace's retained inference data and transcript copies go, and
          # whether Anthropic's human review applies. The API returns this object only if
          # you send `efs-2026-10-01` in the `anthropic-beta` header. The object includes
          # `safeguards_storage` even if your organization doesn't have External Storage
          # enabled. Each of the object's other fields appears only if the corresponding
          # feature is enabled.
          sig do
            returns(
              T.nilable(Anthropic::Beta::Organization::BetaInferenceDataPrivacy)
            )
          end
          attr_reader :inference_data_privacy

          sig do
            params(
              inference_data_privacy:
                Anthropic::Beta::Organization::BetaInferenceDataPrivacy::OrHash
            ).void
          end
          attr_writer :inference_data_privacy

          sig do
            params(
              id: String,
              archived_at: T.nilable(Time),
              compartment_id: String,
              created_at: Time,
              data_residency:
                Anthropic::Beta::Organization::BetaDataResidency::OrHash,
              display_color: String,
              external_key_id: T.nilable(String),
              name: String,
              tags: T::Hash[Symbol, String],
              user_profile_id: T.nilable(String),
              inference_data_privacy:
                Anthropic::Beta::Organization::BetaInferenceDataPrivacy::OrHash,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # ID of the Workspace.
            id:,
            # RFC 3339 datetime string indicating when the Workspace was archived, or `null`
            # if the Workspace is not archived.
            archived_at:,
            # Identifier for this Workspace's encryption compartment. When you configure an
            # AWS KMS customer-managed encryption key (CMEK) that isn't bound to a user
            # profile, reference this value in your KMS key-policy condition so the key is
            # scoped to this compartment. On GCP and Azure, Anthropic enforces the compartment
            # binding automatically; you do not need to reference this value in your key
            # configuration. See the CMEK integration guide for the required key
            # configuration; unless your organization is on Claude Platform on AWS, it
            # includes a separate value used during key validation. On Claude Platform on AWS
            # there is no separate validation value: your organization's own key is validated
            # against this Workspace's own value when it is attached, so if its key policy
            # uses the compartment condition, add this value to it before attaching the key.
            compartment_id:,
            # RFC 3339 datetime string indicating when the Workspace was created.
            created_at:,
            # Data residency configuration.
            data_residency:,
            # Hex color code representing the Workspace in the Anthropic Console.
            display_color:,
            # ID of the customer-managed encryption key (CMEK) configuration to use for this
            # Workspace. Setting this field requires CMEK to be enabled for your organization.
            # When set, data stored for this Workspace is encrypted with the referenced key.
            # Create key configurations with the External Keys API. On Claude Platform on AWS
            # the value for an AWS KMS key is the key's ARN, and your organization's own key
            # must be a single-Region key in the same Region as the Workspace. If that key is
            # outside the Workspace's AWS account, it can be attached only by updating an
            # active Workspace. On that platform the key is validated against this Workspace
            # when it is attached, so a key-policy problem is reported as an error on this
            # request. This field is write-once: once a key is attached to a Workspace it
            # cannot be detached or replaced. To rotate key material, rotate the underlying
            # key on your cloud KMS; the `external_key_id` stays the same.
            external_key_id:,
            # Name of the Workspace.
            name:,
            # User-defined tags as string key-value pairs. Keys may not begin with
            # `anthropic`.
            tags:,
            # ID of the user profile attached to the Workspace, or null if it has none. Every
            # inference request through a Workspace that has a user profile must name that
            # profile.
            user_profile_id:,
            # Where the Workspace's retained inference data and transcript copies go, and
            # whether Anthropic's human review applies. The API returns this object only if
            # you send `efs-2026-10-01` in the `anthropic-beta` header. The object includes
            # `safeguards_storage` even if your organization doesn't have External Storage
            # enabled. Each of the object's other fields appears only if the corresponding
            # feature is enabled.
            inference_data_privacy: nil,
            # Object type.
            #
            # For Workspaces, this is always `"workspace"`.
            type: :workspace
          )
          end

          sig do
            override.returns(
              {
                id: String,
                archived_at: T.nilable(Time),
                compartment_id: String,
                created_at: Time,
                data_residency:
                  Anthropic::Beta::Organization::BetaDataResidency,
                display_color: String,
                external_key_id: T.nilable(String),
                name: String,
                tags: T::Hash[Symbol, String],
                type: Symbol,
                user_profile_id: T.nilable(String),
                inference_data_privacy:
                  Anthropic::Beta::Organization::BetaInferenceDataPrivacy
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
