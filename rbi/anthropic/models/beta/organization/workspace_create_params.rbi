# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class WorkspaceCreateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::WorkspaceCreateParams,
                Anthropic::Internal::AnyHash
              )
            end

          # Name of the Workspace.
          sig { returns(String) }
          attr_accessor :name

          # Data residency configuration for the workspace. If omitted, defaults to
          # `workspace_geo: "us"`, `allowed_inference_geos: "unrestricted"`, and
          # `default_inference_geo: "global"`.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaDataResidencyCreateConfig
              )
            )
          end
          attr_reader :data_residency

          sig do
            params(
              data_residency:
                T.nilable(
                  Anthropic::Beta::Organization::BetaDataResidencyCreateConfig::OrHash
                )
            ).void
          end
          attr_writer :data_residency

          # Hex color code representing the Workspace in the Anthropic Console.
          sig { returns(T.nilable(String)) }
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

          # Where the Workspace's retained inference data and transcript copies go, and
          # whether Anthropic's human review applies. Requires `efs-2026-10-01` in the
          # `anthropic-beta` header. The field can't be null. If you omit it, `human_review`
          # defaults to `enabled`, and both `safeguards_storage` and `transcripts_storage`
          # default to `internal`. With zero data retention, `safeguards_storage` defaults
          # to `none` instead. To set this field, use an OAuth token or an API key that
          # belongs to a user or a service account. An Admin API key can only set
          # `safeguards_storage` to `none`, and only if the organization is on zero data
          # retention and the change doesn't detach storage.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaInferenceDataPrivacyCreateParam
              )
            )
          end
          attr_reader :inference_data_privacy

          sig do
            params(
              inference_data_privacy:
                T.nilable(
                  Anthropic::Beta::Organization::BetaInferenceDataPrivacyCreateParam::OrHash
                )
            ).void
          end
          attr_writer :inference_data_privacy

          # User-defined tags as string key-value pairs. Keys may not begin with
          # `anthropic`.
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_accessor :tags

          # ID of a user profile to attach to the Workspace. Every inference request through
          # the Workspace must then name this user profile; the API rejects a request that
          # names none or a different one. The user profile can't be replaced or removed
          # later, and it can't be deleted until every Workspace that has it is archived.
          sig { returns(T.nilable(String)) }
          attr_accessor :user_profile_id

          # Optional header to specify the beta version(s) you want to use.
          sig do
            returns(
              T.nilable(
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              )
            )
          end
          attr_reader :betas

          sig do
            params(
              betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
            ).void
          end
          attr_writer :betas

          sig do
            params(
              name: String,
              data_residency:
                T.nilable(
                  Anthropic::Beta::Organization::BetaDataResidencyCreateConfig::OrHash
                ),
              display_color: T.nilable(String),
              external_key_id: T.nilable(String),
              inference_data_privacy:
                T.nilable(
                  Anthropic::Beta::Organization::BetaInferenceDataPrivacyCreateParam::OrHash
                ),
              tags: T.nilable(T::Hash[Symbol, String]),
              user_profile_id: T.nilable(String),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Name of the Workspace.
            name:,
            # Data residency configuration for the workspace. If omitted, defaults to
            # `workspace_geo: "us"`, `allowed_inference_geos: "unrestricted"`, and
            # `default_inference_geo: "global"`.
            data_residency: nil,
            # Hex color code representing the Workspace in the Anthropic Console.
            display_color: nil,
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
            external_key_id: nil,
            # Where the Workspace's retained inference data and transcript copies go, and
            # whether Anthropic's human review applies. Requires `efs-2026-10-01` in the
            # `anthropic-beta` header. The field can't be null. If you omit it, `human_review`
            # defaults to `enabled`, and both `safeguards_storage` and `transcripts_storage`
            # default to `internal`. With zero data retention, `safeguards_storage` defaults
            # to `none` instead. To set this field, use an OAuth token or an API key that
            # belongs to a user or a service account. An Admin API key can only set
            # `safeguards_storage` to `none`, and only if the organization is on zero data
            # retention and the change doesn't detach storage.
            inference_data_privacy: nil,
            # User-defined tags as string key-value pairs. Keys may not begin with
            # `anthropic`.
            tags: nil,
            # ID of a user profile to attach to the Workspace. Every inference request through
            # the Workspace must then name this user profile; the API rejects a request that
            # names none or a different one. The user profile can't be replaced or removed
            # later, and it can't be deleted until every Workspace that has it is archived.
            user_profile_id: nil,
            # Optional header to specify the beta version(s) you want to use.
            betas: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                name: String,
                data_residency:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaDataResidencyCreateConfig
                  ),
                display_color: T.nilable(String),
                external_key_id: T.nilable(String),
                inference_data_privacy:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaInferenceDataPrivacyCreateParam
                  ),
                tags: T.nilable(T::Hash[Symbol, String]),
                user_profile_id: T.nilable(String),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions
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
