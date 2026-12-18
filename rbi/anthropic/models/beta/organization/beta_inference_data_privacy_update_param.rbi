# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaInferenceDataPrivacyUpdateParam < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaInferenceDataPrivacyUpdateParam,
                Anthropic::Internal::AnyHash
              )
            end

          # Whether Anthropic's human review applies to the Workspace from now on.
          # `disabled` needs Anthropic's approval. When omitted, unchanged. Cannot be null.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaAnthropicHumanReviewParam
              )
            )
          end
          attr_reader :human_review

          sig do
            params(
              human_review:
                Anthropic::Beta::Organization::BetaAnthropicHumanReviewParam::OrHash
            ).void
          end
          attr_writer :human_review

          # Where the data Anthropic's safeguards systems retain for the Workspace goes once
          # the change takes effect. `external` sends it to the External Storage that
          # `external_storage_id` names. `internal` means no External Storage: it goes to
          # Anthropic's storage or, on a cloud provider's platform, to that provider's
          # storage. Organizations with zero data retention must use the Console to change
          # to `internal`. For these organizations, `none` turns retention off and detaches
          # this field's External Storage, while changing to `external` turns retention on.
          # If an existing Workspace can't change to `external`, create a new one with that
          # storage. When omitted, unchanged. Cannot be null.
          sig do
            returns(
              T.nilable(
                T.any(
                  Anthropic::Beta::Organization::BetaInternalStorageParam,
                  Anthropic::Beta::Organization::BetaExternalStorageMemberParam,
                  Anthropic::Beta::Organization::BetaNoStorageParam
                )
              )
            )
          end
          attr_reader :safeguards_storage

          sig do
            params(
              safeguards_storage:
                T.any(
                  Anthropic::Beta::Organization::BetaInternalStorageParam::OrHash,
                  Anthropic::Beta::Organization::BetaExternalStorageMemberParam::OrHash,
                  Anthropic::Beta::Organization::BetaNoStorageParam::OrHash
                )
            ).void
          end
          attr_writer :safeguards_storage

          # Where copies of the Workspace's transcripts and its cases (Anthropic's safety
          # findings about those transcripts) go once the change takes effect. `external`
          # sends them to the External Storage that `external_storage_id` names. `internal`
          # means no External Storage, so no more copies are made. When omitted, unchanged.
          # Cannot be null.
          sig do
            returns(
              T.nilable(
                T.any(
                  Anthropic::Beta::Organization::BetaInternalStorageParam,
                  Anthropic::Beta::Organization::BetaExternalStorageMemberParam,
                  Anthropic::Beta::Organization::BetaNoStorageParam
                )
              )
            )
          end
          attr_reader :transcripts_storage

          sig do
            params(
              transcripts_storage:
                T.any(
                  Anthropic::Beta::Organization::BetaInternalStorageParam::OrHash,
                  Anthropic::Beta::Organization::BetaExternalStorageMemberParam::OrHash,
                  Anthropic::Beta::Organization::BetaNoStorageParam::OrHash
                )
            ).void
          end
          attr_writer :transcripts_storage

          # Changes to where the Workspace's retained inference data and transcript copies
          # go, and to whether Anthropic's human review applies. An omitted member is
          # unchanged; a member cannot be null.
          sig do
            params(
              human_review:
                Anthropic::Beta::Organization::BetaAnthropicHumanReviewParam::OrHash,
              safeguards_storage:
                T.any(
                  Anthropic::Beta::Organization::BetaInternalStorageParam::OrHash,
                  Anthropic::Beta::Organization::BetaExternalStorageMemberParam::OrHash,
                  Anthropic::Beta::Organization::BetaNoStorageParam::OrHash
                ),
              transcripts_storage:
                T.any(
                  Anthropic::Beta::Organization::BetaInternalStorageParam::OrHash,
                  Anthropic::Beta::Organization::BetaExternalStorageMemberParam::OrHash,
                  Anthropic::Beta::Organization::BetaNoStorageParam::OrHash
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # Whether Anthropic's human review applies to the Workspace from now on.
            # `disabled` needs Anthropic's approval. When omitted, unchanged. Cannot be null.
            human_review: nil,
            # Where the data Anthropic's safeguards systems retain for the Workspace goes once
            # the change takes effect. `external` sends it to the External Storage that
            # `external_storage_id` names. `internal` means no External Storage: it goes to
            # Anthropic's storage or, on a cloud provider's platform, to that provider's
            # storage. Organizations with zero data retention must use the Console to change
            # to `internal`. For these organizations, `none` turns retention off and detaches
            # this field's External Storage, while changing to `external` turns retention on.
            # If an existing Workspace can't change to `external`, create a new one with that
            # storage. When omitted, unchanged. Cannot be null.
            safeguards_storage: nil,
            # Where copies of the Workspace's transcripts and its cases (Anthropic's safety
            # findings about those transcripts) go once the change takes effect. `external`
            # sends them to the External Storage that `external_storage_id` names. `internal`
            # means no External Storage, so no more copies are made. When omitted, unchanged.
            # Cannot be null.
            transcripts_storage: nil
          )
          end

          sig do
            override.returns(
              {
                human_review:
                  Anthropic::Beta::Organization::BetaAnthropicHumanReviewParam,
                safeguards_storage:
                  T.any(
                    Anthropic::Beta::Organization::BetaInternalStorageParam,
                    Anthropic::Beta::Organization::BetaExternalStorageMemberParam,
                    Anthropic::Beta::Organization::BetaNoStorageParam
                  ),
                transcripts_storage:
                  T.any(
                    Anthropic::Beta::Organization::BetaInternalStorageParam,
                    Anthropic::Beta::Organization::BetaExternalStorageMemberParam,
                    Anthropic::Beta::Organization::BetaNoStorageParam
                  )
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
