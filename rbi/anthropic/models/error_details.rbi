# typed: strong

module Anthropic
  module Models
    module ErrorDetails
      extend Anthropic::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            Anthropic::AvailableToolsLimitExceededErrorDetails,
            Anthropic::ClaudeCodeKeyCreatorNotMemberErrorDetails,
            Anthropic::ClaudeCodeVersionTooOldErrorDetails,
            Anthropic::CMEKKeyDisabledErrorDetails,
            Anthropic::CMEKKeyNetworkBlockedErrorDetails,
            Anthropic::CMEKNotApprovedErrorDetails,
            Anthropic::CompactionBlockAmbiguousErrorDetails,
            Anthropic::CompactionBlockMisplacedErrorDetails,
            Anthropic::CompactionContentMismatchErrorDetails,
            Anthropic::CompactionIncompleteTurnErrorDetails,
            Anthropic::CompactionNothingToSummarizeErrorDetails,
            Anthropic::CompactionSignatureInvalidErrorDetails,
            Anthropic::CompactionTooManyToolReferencesErrorDetails,
            Anthropic::CompactionToolChangesMismatchErrorDetails,
            Anthropic::ImageDimensionsTooLargeErrorDetails,
            Anthropic::InferenceGeoRequiredErrorDetails,
            Anthropic::MediaDownloadFailedErrorDetails,
            Anthropic::MediaProcessingFailedErrorDetails,
            Anthropic::OrganizationOnHoldErrorDetails,
            Anthropic::OrganizationURLFetchDisabledErrorDetails,
            Anthropic::RequestBodyEncodingInvalidErrorDetails,
            Anthropic::RequestBodyEncodingUnsupportedErrorDetails,
            Anthropic::RequestJSONValuesLimitExceededErrorDetails,
            Anthropic::ThreadAlreadyContinuedErrorDetails,
            Anthropic::ThreadContinueInFlightErrorDetails,
            Anthropic::ThreadFingerprintMismatchErrorDetails,
            Anthropic::ThreadUnsupportedRequestErrorDetails,
            Anthropic::ToolNameConflictErrorDetails,
            Anthropic::ToolReferenceUnresolvedErrorDetails,
            Anthropic::UserProfileRequiredErrorDetails,
            Anthropic::LinkedOrganizationBillingUnavailableErrorDetails,
            Anthropic::LinkedOrganizationSpendLimitReachedErrorDetails,
            Anthropic::LinkedBillingRequiredErrorDetails,
            Anthropic::OrganizationMediaURLsDisabledErrorDetails,
            Anthropic::UserProfileBillingNotAuthorizedErrorDetails,
            Anthropic::UserProfileNotBillableErrorDetails,
            Anthropic::ThreadNotFoundErrorDetails,
            Anthropic::SkillReadBlockedUndecryptableErrorDetails,
            Anthropic::RequestBodyTooLargeAfterDecodingErrorDetails,
            Anthropic::ContractSpendLimitReachedErrorDetails,
            Anthropic::EnforcedSpendLimitReachedErrorDetails,
            Anthropic::RampLimitExceededErrorDetails,
            Anthropic::SchemaCompilationRateLimitExceededErrorDetails,
            Anthropic::CMEKKeyUnreachableErrorDetails,
            Anthropic::StorageNotReadyErrorDetails,
            Anthropic::CompactionUnavailableErrorDetails,
            Anthropic::DocumentTextLimitExceededErrorDetails,
            Anthropic::WorkspaceHumanReviewDisabledErrorDetails,
            Anthropic::StorageQuotaExceededErrorDetails,
            Anthropic::FileNotDownloadableErrorDetails,
            Anthropic::FileExpiredErrorDetails,
            Anthropic::CMEKContextUnavailableErrorDetails,
            Anthropic::Organization::OrgAPIKeyLimitExceededErrorDetails,
            Anthropic::Organization::WorkspaceAPIKeyLimitExceededErrorDetails,
            Anthropic::APIKeyRequesterUnconfirmedErrorDetails,
            Anthropic::SandboxEgressRestrictedErrorDetails,
            Anthropic::UserProfileNotFoundErrorDetails,
            Anthropic::Organization::ExternalKeyInWorkspacePolicyErrorDetails,
            Anthropic::Organization::AlreadyMemberErrorDetails,
            Anthropic::Organization::CannotInviteEmailsWithUnverifiedDomainsErrorDetails,
            Anthropic::Organization::EmailDomainNotAllowedErrorDetails,
            Anthropic::Organization::InviteAlreadyExistsErrorDetails,
            Anthropic::OrgMemberLimitExceededErrorDetails,
            Anthropic::Organization::RBACGroupGrantsOwnerAccessErrorDetails,
            Anthropic::Organization::RBACGroupOwnerAccessUnconfirmedErrorDetails,
            Anthropic::Organization::CannotRemoveLastMemberErrorDetails,
            Anthropic::ConcurrentMembershipChangeErrorDetails,
            Anthropic::Organization::ExternalKeyValidationFailedErrorDetails,
            Anthropic::Organization::ExternalKeyValidationTimedOutErrorDetails,
            Anthropic::Organization::KeyProfileMismatchErrorDetails,
            Anthropic::Organization::WorkspacePolicyViolationErrorDetails,
            Anthropic::Organization::ExternalKeyChangedErrorDetails,
            Anthropic::Organization::WorkspaceCreatedIncompleteErrorDetails,
            Anthropic::Organization::BAAConfirmationRequiredErrorDetails,
            Anthropic::Organization::StorageProfileMismatchErrorDetails,
            Anthropic::Organization::UserProfileClearedErrorDetails,
            Anthropic::ChangeOutcomeUnknownErrorDetails,
            Anthropic::Organization::StorageAttachedDuringArchiveErrorDetails,
            Anthropic::Organization::WorkspaceMemberLimitExceededErrorDetails,
            Anthropic::Organization::ComplianceAPIInUseErrorDetails,
            Anthropic::OrganizationTypeNotSupportedErrorDetails,
            Anthropic::ParentOrganizationRequiredErrorDetails,
            Anthropic::RBACRoleNotFoundErrorDetails,
            Anthropic::UnsupportedCharsetErrorDetails,
            Anthropic::Organization::PluginNameTakenErrorDetails,
            Anthropic::SkillNameTakenErrorDetails,
            Anthropic::Organization::RegistrationPendingErrorDetails,
            Anthropic::Organization::ScanFailedErrorDetails,
            Anthropic::Organization::ScanPendingErrorDetails,
            Anthropic::BetaMCPServerNameInvalidErrorDetails,
            Anthropic::Beta::BetaResumptionRequestChangedErrorDetails,
            Anthropic::Beta::BetaResumptionTokenInvalidErrorDetails,
            Anthropic::Beta::BetaResumptionTokenRequiredErrorDetails,
            Anthropic::Beta::BetaResumptionTokenUnusableErrorDetails,
            Anthropic::BetaOrganizationMCPServersDisabledErrorDetails,
            Anthropic::Beta::BetaResumptionTokenCheckUnavailableErrorDetails,
            Anthropic::Beta::BetaEnvironmentCreateDisabledErrorDetails,
            Anthropic::Beta::BetaEnvironmentArchivedErrorDetails,
            Anthropic::Beta::BetaInvalidConfigTypeChangeErrorDetails,
            Anthropic::Beta::BetaEnvironmentUpdateDisabledErrorDetails,
            Anthropic::Beta::Environments::BetaHeartbeatPreconditionFailedErrorDetails,
            Anthropic::Beta::BetaInvalidMetadataErrorDetails,
            Anthropic::Beta::BetaAuthorizationCheckUnavailableErrorDetails,
            Anthropic::Beta::UserProfiles::BetaEligibilityListNotFoundErrorDetails,
            Anthropic::Beta::UserProfiles::BetaEligibilityListFileRetiredErrorDetails,
            Anthropic::Beta::Organization::BetaGrantRequiredErrorDetails,
            Anthropic::Beta::BetaOrganizationNotEligibleErrorDetails,
            Anthropic::Beta::Organization::BetaProviderNotAllowedErrorDetails,
            Anthropic::Beta::Organization::BetaUnsupportedRegionErrorDetails,
            Anthropic::Beta::Organization::BetaStorageAlreadyRegisteredErrorDetails,
            Anthropic::Beta::Organization::BetaInvalidStorageARNErrorDetails,
            Anthropic::Beta::Organization::BetaExternalStorageInUseErrorDetails,
            Anthropic::Beta::Organization::BetaExternalStorageInWorkspacePolicyErrorDetails,
            Anthropic::Beta::Organization::BetaStorageVerificationFailedErrorDetails,
            Anthropic::BetaExternalKeyNotFoundErrorDetails,
            Anthropic::BetaExternalKeyProviderMismatchErrorDetails,
            Anthropic::BetaGCPProjectNotVerifiedErrorDetails,
            Anthropic::BetaRegionNotSupportedErrorDetails,
            Anthropic::BetaStorageNotApprovedErrorDetails,
            Anthropic::BetaGCPProjectControlledByAnotherOrganizationErrorDetails,
            Anthropic::BetaStorageInUseErrorDetails,
            Anthropic::Beta::Organization::BetaCannotSignOutPrimaryOwnerErrorDetails,
            Anthropic::Beta::Organization::BetaCannotSignOutSelfErrorDetails,
            Anthropic::BetaOrganizationNotEnrolledInBetaErrorDetails,
            Anthropic::Beta::Organization::BetaCannotSignOutManagedMemberErrorDetails,
            Anthropic::Beta::Organization::BetaCannotSignOutMembershipAdminErrorDetails,
            Anthropic::Beta::Organization::BetaCannotSignOutOwnerErrorDetails,
            Anthropic::Beta::Organization::BetaCannotSignOutPrivilegedMemberErrorDetails,
            Anthropic::Beta::BetaApprovalRequiredErrorDetails,
            Anthropic::Beta::Organization::BetaExternalStorageNotAvailableErrorDetails,
            Anthropic::Beta::BetaHumanReviewNotAvailableErrorDetails,
            Anthropic::Beta::Organization::BetaHumanReviewOnWithExternalStorageErrorDetails,
            Anthropic::Beta::Organization::BetaStorageCapacityReachedErrorDetails,
            Anthropic::Beta::Organization::BetaStorageNotAttachableErrorDetails,
            Anthropic::Beta::Organization::BetaTranscriptsStorageRequiredErrorDetails,
            Anthropic::Beta::Organization::BetaStorageAttachLimitReachedErrorDetails,
            Anthropic::Beta::Organization::BetaStorageProfileStillRequiredErrorDetails,
            Anthropic::Beta::Organization::BetaStorageChangedConcurrentlyErrorDetails,
            Anthropic::Beta::Organization::BetaWorkspaceChangedConcurrentlyErrorDetails,
            Anthropic::BetaIPNotInAllowedRangeErrorDetails,
            Anthropic::Beta::Organization::BetaIPAllowlistCannotRemoveLastRangeErrorDetails,
            Anthropic::Beta::Organization::BetaIPAllowlistDuplicateRangeErrorDetails,
            Anthropic::Beta::Organization::BetaIPAllowlistRangeTooBroadErrorDetails,
            Anthropic::Beta::Organization::BetaIPAllowlistTooManyChangesErrorDetails,
            Anthropic::Beta::Organization::BetaIPAllowlistTooManyRangesErrorDetails,
            Anthropic::Beta::Organization::BetaIPAllowlistWouldLockOutErrorDetails,
            Anthropic::Beta::Organization::BetaIPAllowlistChangesDisabledErrorDetails,
            Anthropic::Beta::Organization::BetaIPAllowlistBusyErrorDetails,
            Anthropic::Beta::Organization::BetaIPAllowlistVersionMismatchErrorDetails,
            Anthropic::Beta::BetaReportPageTooLargeErrorDetails,
            Anthropic::Beta::BetaTooManyReportGroupsErrorDetails,
            Anthropic::Beta::Organization::BetaSpendLimitsAdminAPIWritesNotEnabledErrorDetails,
            Anthropic::Beta::Organization::BetaTooManyConnectorsErrorDetails,
            Anthropic::Beta::Organization::BetaTooManyConnectorRequestsErrorDetails,
            Anthropic::Beta::Organization::BetaConnectorPreviouslyRemovedErrorDetails,
            Anthropic::Beta::Organization::BetaConnectorRequestDeniedErrorDetails,
            Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails,
            Anthropic::Beta::Organization::BetaConnectorUnavailableErrorDetails,
            Anthropic::Beta::BetaLegalAttestationRequiredErrorDetails,
            Anthropic::Beta::Organization::BetaBlockNotRemovedErrorDetails,
            Anthropic::Beta::Organization::BetaConnectorRequestApprovedErrorDetails,
            Anthropic::Beta::Organization::BetaBlockNotRecordedErrorDetails,
            Anthropic::Beta::Organization::Apps::BetaTagKeyNotListErrorDetails,
            Anthropic::Beta::BetaInvalidTagValueErrorDetails,
            Anthropic::Beta::Organization::Apps::BetaTagKeyArchivedErrorDetails,
            Anthropic::Beta::Organization::Apps::BetaTooManyListedTagValuesErrorDetails,
            Anthropic::Beta::Organization::Apps::BetaTagValueArchivedErrorDetails,
            Anthropic::Beta::Organization::Apps::BetaTagValueNotOnListErrorDetails,
            Anthropic::Beta::Organization::Apps::BetaTooManyUnlistedTagValuesErrorDetails,
            Anthropic::Beta::Organization::Apps::BetaUnknownTagKeyErrorDetails,
            Anthropic::BetaRequestBodyTimeoutErrorDetails,
            Anthropic::Beta::Organization::ClaudeCode::BetaSettingsDocumentLimitExceededErrorDetails,
            Anthropic::Beta::Organization::ClaudeCode::BetaSettingsHistoryLimitExceededErrorDetails,
            Anthropic::Beta::Organization::ClaudeCode::BetaCMEKFeatureUnsupportedErrorDetails,
            Anthropic::Beta::Organization::ClaudeCode::BetaRBACGroupManagedSettingsNotFoundErrorDetails,
            Anthropic::Beta::Organization::ClaudeCode::BetaRBACGroupOrderLimitExceededErrorDetails,
            Anthropic::Beta::Organization::BetaRBACGroupNotFoundErrorDetails,
            Anthropic::Beta::Organization::BetaSlackChannelSetUpSettingsRefusedErrorDetails,
            Anthropic::Beta::Organization::BetaAPIKeyScopeMissingErrorDetails,
            Anthropic::Beta::Organization::BetaClaudeTagWritesNotEnabledErrorDetails,
            Anthropic::Beta::Organization::BetaComplianceConfigurationRestrictedErrorDetails,
            Anthropic::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredErrorDetails,
            Anthropic::Beta::BetaEnvironmentNotFoundErrorDetails,
            Anthropic::Beta::Organization::BetaSlackChannelSetUpEnvironmentNotFoundErrorDetails,
            Anthropic::Beta::Organization::BetaSlackChannelSetUpSettingsConflictErrorDetails,
            Anthropic::Beta::Organization::BetaBundleLimitExceededErrorDetails,
            Anthropic::BetaCMEKNotRuledOutErrorDetails,
            Anthropic::BetaCMEKOperationUnsupportedErrorDetails,
            Anthropic::BetaRemoteSessionsNotEnabledErrorDetails,
            Anthropic::Beta::Organization::BetaBundleAttachmentNotSupportedErrorDetails,
            Anthropic::Beta::Organization::BetaBundleOnCallErrorDetails,
            Anthropic::Beta::Organization::BetaPluginLimitExceededErrorDetails,
            Anthropic::Beta::Organization::BetaPluginNotAvailableErrorDetails,
            Anthropic::Beta::Organization::BetaRepositoryLimitExceededErrorDetails,
            Anthropic::Beta::Organization::BetaRepositoryNotAvailableErrorDetails,
            Anthropic::Beta::Organization::BetaRepositoryReadOnlyErrorDetails,
            Anthropic::Beta::Organization::BetaRepositoryRenamedErrorDetails,
            Anthropic::Beta::Organization::BetaRepositoryWritableErrorDetails,
            Anthropic::BetaCredentialAuthRequiredErrorDetails,
            Anthropic::BetaCredentialHostNotAllowedErrorDetails,
            Anthropic::BetaCredentialHostRestrictedErrorDetails,
            Anthropic::BetaCredentialLimitExceededErrorDetails,
            Anthropic::BetaCredentialAlreadyExistsErrorDetails,
            Anthropic::BetaCredentialHostInUseErrorDetails,
            Anthropic::BetaCredentialReadOnlyErrorDetails,
            Anthropic::Beta::Organization::BetaClaudeTagCredentialsNotEnabledErrorDetails,
            Anthropic::Beta::Organization::BetaDomainLimitExceededErrorDetails,
            Anthropic::Beta::Organization::BetaDomainAlreadyExistsErrorDetails,
            Anthropic::Beta::Organization::BetaDomainReadOnlyErrorDetails
          )
        end

      module ErrorCode
        extend Anthropic::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Anthropic::ErrorDetails::ErrorCode) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AVAILABLE_TOOLS_LIMIT_EXCEEDED =
          T.let(
            :available_tools_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CLAUDE_CODE_KEY_CREATOR_NOT_MEMBER =
          T.let(
            :claude_code_key_creator_not_member,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CLAUDE_CODE_VERSION_TOO_OLD =
          T.let(
            :claude_code_version_too_old,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CMEK_KEY_DISABLED =
          T.let(
            :cmek_key_disabled,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CMEK_KEY_NETWORK_BLOCKED =
          T.let(
            :cmek_key_network_blocked,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CMEK_NOT_APPROVED =
          T.let(
            :cmek_not_approved,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        COMPACTION_BLOCK_AMBIGUOUS =
          T.let(
            :compaction_block_ambiguous,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        COMPACTION_BLOCK_MISPLACED =
          T.let(
            :compaction_block_misplaced,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        COMPACTION_CONTENT_MISMATCH =
          T.let(
            :compaction_content_mismatch,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        COMPACTION_INCOMPLETE_TURN =
          T.let(
            :compaction_incomplete_turn,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        COMPACTION_NOTHING_TO_SUMMARIZE =
          T.let(
            :compaction_nothing_to_summarize,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        COMPACTION_SIGNATURE_INVALID =
          T.let(
            :compaction_signature_invalid,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        COMPACTION_TOO_MANY_TOOL_REFERENCES =
          T.let(
            :compaction_too_many_tool_references,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        COMPACTION_TOOL_CHANGES_MISMATCH =
          T.let(
            :compaction_tool_changes_mismatch,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        IMAGE_DIMENSIONS_TOO_LARGE =
          T.let(
            :image_dimensions_too_large,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        INFERENCE_GEO_REQUIRED =
          T.let(
            :inference_geo_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        MEDIA_DOWNLOAD_FAILED =
          T.let(
            :media_download_failed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        MEDIA_PROCESSING_FAILED =
          T.let(
            :media_processing_failed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ORGANIZATION_ON_HOLD =
          T.let(
            :organization_on_hold,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ORGANIZATION_URL_FETCH_DISABLED =
          T.let(
            :organization_url_fetch_disabled,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REQUEST_BODY_ENCODING_INVALID =
          T.let(
            :request_body_encoding_invalid,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REQUEST_BODY_ENCODING_UNSUPPORTED =
          T.let(
            :request_body_encoding_unsupported,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REQUEST_JSON_VALUES_LIMIT_EXCEEDED =
          T.let(
            :request_json_values_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        THREAD_ALREADY_CONTINUED =
          T.let(
            :thread_already_continued,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        THREAD_CONTINUE_IN_FLIGHT =
          T.let(
            :thread_continue_in_flight,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        THREAD_FINGERPRINT_MISMATCH =
          T.let(
            :thread_fingerprint_mismatch,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        THREAD_UNSUPPORTED_REQUEST =
          T.let(
            :thread_unsupported_request,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        TOOL_NAME_CONFLICT =
          T.let(
            :tool_name_conflict,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        TOOL_REFERENCE_UNRESOLVED =
          T.let(
            :tool_reference_unresolved,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        USER_PROFILE_REQUIRED =
          T.let(
            :user_profile_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        LINKED_ORGANIZATION_BILLING_UNAVAILABLE =
          T.let(
            :linked_organization_billing_unavailable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        LINKED_ORGANIZATION_SPEND_LIMIT_REACHED =
          T.let(
            :linked_organization_spend_limit_reached,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        LINKED_BILLING_REQUIRED =
          T.let(
            :linked_billing_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ORGANIZATION_MEDIA_URLS_DISABLED =
          T.let(
            :organization_media_urls_disabled,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        USER_PROFILE_BILLING_NOT_AUTHORIZED =
          T.let(
            :user_profile_billing_not_authorized,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        USER_PROFILE_NOT_BILLABLE =
          T.let(
            :user_profile_not_billable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        THREAD_NOT_FOUND =
          T.let(
            :thread_not_found,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        SKILL_READ_BLOCKED_UNDECRYPTABLE =
          T.let(
            :skill_read_blocked_undecryptable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REQUEST_BODY_TOO_LARGE_AFTER_DECODING =
          T.let(
            :request_body_too_large_after_decoding,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CONTRACT_SPEND_LIMIT_REACHED =
          T.let(
            :contract_spend_limit_reached,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ENFORCED_SPEND_LIMIT_REACHED =
          T.let(
            :enforced_spend_limit_reached,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        RAMP_LIMIT_EXCEEDED =
          T.let(
            :ramp_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        SCHEMA_COMPILATION_RATE_LIMIT_EXCEEDED =
          T.let(
            :schema_compilation_rate_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CMEK_KEY_UNREACHABLE =
          T.let(
            :cmek_key_unreachable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_NOT_READY =
          T.let(
            :storage_not_ready,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        COMPACTION_UNAVAILABLE =
          T.let(
            :compaction_unavailable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        DOCUMENT_TEXT_LIMIT_EXCEEDED =
          T.let(
            :document_text_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        WORKSPACE_HUMAN_REVIEW_DISABLED =
          T.let(
            :workspace_human_review_disabled,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_QUOTA_EXCEEDED =
          T.let(
            :storage_quota_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        FILE_NOT_DOWNLOADABLE =
          T.let(
            :file_not_downloadable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        FILE_EXPIRED =
          T.let(:file_expired, Anthropic::ErrorDetails::ErrorCode::TaggedSymbol)
        CMEK_CONTEXT_UNAVAILABLE =
          T.let(
            :cmek_context_unavailable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ORG_API_KEY_LIMIT_EXCEEDED =
          T.let(
            :org_api_key_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        WORKSPACE_API_KEY_LIMIT_EXCEEDED =
          T.let(
            :workspace_api_key_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        API_KEY_REQUESTER_UNCONFIRMED =
          T.let(
            :api_key_requester_unconfirmed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        SANDBOX_EGRESS_RESTRICTED =
          T.let(
            :sandbox_egress_restricted,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        USER_PROFILE_NOT_FOUND =
          T.let(
            :user_profile_not_found,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        EXTERNAL_KEY_IN_WORKSPACE_POLICY =
          T.let(
            :external_key_in_workspace_policy,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ALREADY_MEMBER =
          T.let(
            :already_member,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CANNOT_INVITE_EMAILS_WITH_UNVERIFIED_DOMAINS =
          T.let(
            :cannot_invite_emails_with_unverified_domains,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        EMAIL_DOMAIN_NOT_ALLOWED =
          T.let(
            :email_domain_not_allowed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        INVITE_ALREADY_EXISTS =
          T.let(
            :invite_already_exists,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ORG_MEMBER_LIMIT_EXCEEDED =
          T.let(
            :org_member_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        RBAC_GROUP_GRANTS_OWNER_ACCESS =
          T.let(
            :rbac_group_grants_owner_access,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        RBAC_GROUP_OWNER_ACCESS_UNCONFIRMED =
          T.let(
            :rbac_group_owner_access_unconfirmed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CANNOT_REMOVE_LAST_MEMBER =
          T.let(
            :cannot_remove_last_member,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CONCURRENT_MEMBERSHIP_CHANGE =
          T.let(
            :concurrent_membership_change,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        EXTERNAL_KEY_VALIDATION_FAILED =
          T.let(
            :external_key_validation_failed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        EXTERNAL_KEY_VALIDATION_TIMED_OUT =
          T.let(
            :external_key_validation_timed_out,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        KEY_PROFILE_MISMATCH =
          T.let(
            :key_profile_mismatch,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        WORKSPACE_POLICY_VIOLATION =
          T.let(
            :workspace_policy_violation,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        EXTERNAL_KEY_CHANGED =
          T.let(
            :external_key_changed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        WORKSPACE_CREATED_INCOMPLETE =
          T.let(
            :workspace_created_incomplete,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        BAA_CONFIRMATION_REQUIRED =
          T.let(
            :baa_confirmation_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_PROFILE_MISMATCH =
          T.let(
            :storage_profile_mismatch,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        USER_PROFILE_CLEARED =
          T.let(
            :user_profile_cleared,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CHANGE_OUTCOME_UNKNOWN =
          T.let(
            :change_outcome_unknown,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_ATTACHED_DURING_ARCHIVE =
          T.let(
            :storage_attached_during_archive,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        WORKSPACE_MEMBER_LIMIT_EXCEEDED =
          T.let(
            :workspace_member_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        COMPLIANCE_API_IN_USE =
          T.let(
            :compliance_api_in_use,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ORGANIZATION_TYPE_NOT_SUPPORTED =
          T.let(
            :organization_type_not_supported,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        PARENT_ORGANIZATION_REQUIRED =
          T.let(
            :parent_organization_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        RBAC_ROLE_NOT_FOUND =
          T.let(
            :rbac_role_not_found,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        UNSUPPORTED_CHARSET =
          T.let(
            :unsupported_charset,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        PLUGIN_NAME_TAKEN =
          T.let(
            :plugin_name_taken,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        SKILL_NAME_TAKEN =
          T.let(
            :skill_name_taken,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REGISTRATION_PENDING =
          T.let(
            :registration_pending,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        SCAN_FAILED =
          T.let(:scan_failed, Anthropic::ErrorDetails::ErrorCode::TaggedSymbol)
        SCAN_PENDING =
          T.let(:scan_pending, Anthropic::ErrorDetails::ErrorCode::TaggedSymbol)
        MCP_SERVER_NAME_INVALID =
          T.let(
            :mcp_server_name_invalid,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        RESUMPTION_REQUEST_CHANGED =
          T.let(
            :resumption_request_changed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        RESUMPTION_TOKEN_INVALID =
          T.let(
            :resumption_token_invalid,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        RESUMPTION_TOKEN_REQUIRED =
          T.let(
            :resumption_token_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        RESUMPTION_TOKEN_UNUSABLE =
          T.let(
            :resumption_token_unusable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ORGANIZATION_MCP_SERVERS_DISABLED =
          T.let(
            :organization_mcp_servers_disabled,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        RESUMPTION_TOKEN_CHECK_UNAVAILABLE =
          T.let(
            :resumption_token_check_unavailable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ENVIRONMENT_CREATE_DISABLED =
          T.let(
            :environment_create_disabled,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ENVIRONMENT_ARCHIVED =
          T.let(
            :environment_archived,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        INVALID_CONFIG_TYPE_CHANGE =
          T.let(
            :invalid_config_type_change,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ENVIRONMENT_UPDATE_DISABLED =
          T.let(
            :environment_update_disabled,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        HEARTBEAT_PRECONDITION_FAILED =
          T.let(
            :heartbeat_precondition_failed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        INVALID_METADATA =
          T.let(
            :invalid_metadata,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        AUTHORIZATION_CHECK_UNAVAILABLE =
          T.let(
            :authorization_check_unavailable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ELIGIBILITY_LIST_NOT_FOUND =
          T.let(
            :eligibility_list_not_found,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ELIGIBILITY_LIST_FILE_RETIRED =
          T.let(
            :eligibility_list_file_retired,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        GRANT_REQUIRED =
          T.let(
            :grant_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ORGANIZATION_NOT_ELIGIBLE =
          T.let(
            :organization_not_eligible,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        PROVIDER_NOT_ALLOWED =
          T.let(
            :provider_not_allowed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        UNSUPPORTED_REGION =
          T.let(
            :unsupported_region,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_ALREADY_REGISTERED =
          T.let(
            :storage_already_registered,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        INVALID_STORAGE_ARN =
          T.let(
            :invalid_storage_arn,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        EXTERNAL_STORAGE_IN_USE =
          T.let(
            :external_storage_in_use,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        EXTERNAL_STORAGE_IN_WORKSPACE_POLICY =
          T.let(
            :external_storage_in_workspace_policy,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_VERIFICATION_FAILED =
          T.let(
            :storage_verification_failed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        EXTERNAL_KEY_NOT_FOUND =
          T.let(
            :external_key_not_found,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        EXTERNAL_KEY_PROVIDER_MISMATCH =
          T.let(
            :external_key_provider_mismatch,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        GCP_PROJECT_NOT_VERIFIED =
          T.let(
            :gcp_project_not_verified,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REGION_NOT_SUPPORTED =
          T.let(
            :region_not_supported,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_NOT_APPROVED =
          T.let(
            :storage_not_approved,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        GCP_PROJECT_CONTROLLED_BY_ANOTHER_ORGANIZATION =
          T.let(
            :gcp_project_controlled_by_another_organization,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_IN_USE =
          T.let(
            :storage_in_use,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CANNOT_SIGN_OUT_PRIMARY_OWNER =
          T.let(
            :cannot_sign_out_primary_owner,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CANNOT_SIGN_OUT_SELF =
          T.let(
            :cannot_sign_out_self,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ORGANIZATION_NOT_ENROLLED_IN_BETA =
          T.let(
            :organization_not_enrolled_in_beta,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CANNOT_SIGN_OUT_MANAGED_MEMBER =
          T.let(
            :cannot_sign_out_managed_member,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CANNOT_SIGN_OUT_MEMBERSHIP_ADMIN =
          T.let(
            :cannot_sign_out_membership_admin,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CANNOT_SIGN_OUT_OWNER =
          T.let(
            :cannot_sign_out_owner,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CANNOT_SIGN_OUT_PRIVILEGED_MEMBER =
          T.let(
            :cannot_sign_out_privileged_member,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        APPROVAL_REQUIRED =
          T.let(
            :approval_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        EXTERNAL_STORAGE_NOT_AVAILABLE =
          T.let(
            :external_storage_not_available,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        HUMAN_REVIEW_NOT_AVAILABLE =
          T.let(
            :human_review_not_available,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        HUMAN_REVIEW_ON_WITH_EXTERNAL_STORAGE =
          T.let(
            :human_review_on_with_external_storage,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_CAPACITY_REACHED =
          T.let(
            :storage_capacity_reached,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_NOT_ATTACHABLE =
          T.let(
            :storage_not_attachable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        TRANSCRIPTS_STORAGE_REQUIRED =
          T.let(
            :transcripts_storage_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_ATTACH_LIMIT_REACHED =
          T.let(
            :storage_attach_limit_reached,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_PROFILE_STILL_REQUIRED =
          T.let(
            :storage_profile_still_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        STORAGE_CHANGED_CONCURRENTLY =
          T.let(
            :storage_changed_concurrently,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        WORKSPACE_CHANGED_CONCURRENTLY =
          T.let(
            :workspace_changed_concurrently,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        IP_NOT_IN_ALLOWED_RANGE =
          T.let(
            :ip_not_in_allowed_range,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        IP_ALLOWLIST_CANNOT_REMOVE_LAST_RANGE =
          T.let(
            :ip_allowlist_cannot_remove_last_range,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        IP_ALLOWLIST_DUPLICATE_RANGE =
          T.let(
            :ip_allowlist_duplicate_range,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        IP_ALLOWLIST_RANGE_TOO_BROAD =
          T.let(
            :ip_allowlist_range_too_broad,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        IP_ALLOWLIST_TOO_MANY_CHANGES =
          T.let(
            :ip_allowlist_too_many_changes,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        IP_ALLOWLIST_TOO_MANY_RANGES =
          T.let(
            :ip_allowlist_too_many_ranges,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        IP_ALLOWLIST_WOULD_LOCK_OUT =
          T.let(
            :ip_allowlist_would_lock_out,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        IP_ALLOWLIST_CHANGES_DISABLED =
          T.let(
            :ip_allowlist_changes_disabled,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        IP_ALLOWLIST_BUSY =
          T.let(
            :ip_allowlist_busy,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        IP_ALLOWLIST_VERSION_MISMATCH =
          T.let(
            :ip_allowlist_version_mismatch,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REPORT_PAGE_TOO_LARGE =
          T.let(
            :report_page_too_large,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        TOO_MANY_REPORT_GROUPS =
          T.let(
            :too_many_report_groups,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        SPEND_LIMITS_ADMIN_API_WRITES_NOT_ENABLED =
          T.let(
            :spend_limits_admin_api_writes_not_enabled,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        TOO_MANY_CONNECTORS =
          T.let(
            :too_many_connectors,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        TOO_MANY_CONNECTOR_REQUESTS =
          T.let(
            :too_many_connector_requests,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CONNECTOR_PREVIOUSLY_REMOVED =
          T.let(
            :connector_previously_removed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CONNECTOR_REQUEST_DENIED =
          T.let(
            :connector_request_denied,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CONNECTOR_REQUIRES_SETUP =
          T.let(
            :connector_requires_setup,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CONNECTOR_UNAVAILABLE =
          T.let(
            :connector_unavailable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        LEGAL_ATTESTATION_REQUIRED =
          T.let(
            :legal_attestation_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        BLOCK_NOT_REMOVED =
          T.let(
            :block_not_removed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CONNECTOR_REQUEST_APPROVED =
          T.let(
            :connector_request_approved,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        BLOCK_NOT_RECORDED =
          T.let(
            :block_not_recorded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        TAG_KEY_NOT_LIST =
          T.let(
            :tag_key_not_list,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        INVALID_TAG_VALUE =
          T.let(
            :invalid_tag_value,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        TAG_KEY_ARCHIVED =
          T.let(
            :tag_key_archived,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        TOO_MANY_LISTED_TAG_VALUES =
          T.let(
            :too_many_listed_tag_values,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        TAG_VALUE_ARCHIVED =
          T.let(
            :tag_value_archived,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        TAG_VALUE_NOT_ON_LIST =
          T.let(
            :tag_value_not_on_list,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        TOO_MANY_UNLISTED_TAG_VALUES =
          T.let(
            :too_many_unlisted_tag_values,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        UNKNOWN_TAG_KEY =
          T.let(
            :unknown_tag_key,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REQUEST_BODY_TIMEOUT =
          T.let(
            :request_body_timeout,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        SETTINGS_DOCUMENT_LIMIT_EXCEEDED =
          T.let(
            :settings_document_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        SETTINGS_HISTORY_LIMIT_EXCEEDED =
          T.let(
            :settings_history_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CMEK_FEATURE_UNSUPPORTED =
          T.let(
            :cmek_feature_unsupported,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        RBAC_GROUP_MANAGED_SETTINGS_NOT_FOUND =
          T.let(
            :rbac_group_managed_settings_not_found,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        RBAC_GROUP_ORDER_LIMIT_EXCEEDED =
          T.let(
            :rbac_group_order_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        RBAC_GROUP_NOT_FOUND =
          T.let(
            :rbac_group_not_found,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        SLACK_CHANNEL_SET_UP_SETTINGS_REFUSED =
          T.let(
            :slack_channel_set_up_settings_refused,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        API_KEY_SCOPE_MISSING =
          T.let(
            :api_key_scope_missing,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CLAUDE_TAG_WRITES_NOT_ENABLED =
          T.let(
            :claude_tag_writes_not_enabled,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        COMPLIANCE_CONFIGURATION_RESTRICTED =
          T.let(
            :compliance_configuration_restricted,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ORGANIZATION_LEVEL_SCOPED_API_KEY_REQUIRED =
          T.let(
            :organization_level_scoped_api_key_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        ENVIRONMENT_NOT_FOUND =
          T.let(
            :environment_not_found,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        SLACK_CHANNEL_SET_UP_ENVIRONMENT_NOT_FOUND =
          T.let(
            :slack_channel_set_up_environment_not_found,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        SLACK_CHANNEL_SET_UP_SETTINGS_CONFLICT =
          T.let(
            :slack_channel_set_up_settings_conflict,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        BUNDLE_LIMIT_EXCEEDED =
          T.let(
            :bundle_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CMEK_NOT_RULED_OUT =
          T.let(
            :cmek_not_ruled_out,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CMEK_OPERATION_UNSUPPORTED =
          T.let(
            :cmek_operation_unsupported,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REMOTE_SESSIONS_NOT_ENABLED =
          T.let(
            :remote_sessions_not_enabled,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        BUNDLE_ATTACHMENT_NOT_SUPPORTED =
          T.let(
            :bundle_attachment_not_supported,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        BUNDLE_ON_CALL =
          T.let(
            :bundle_on_call,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        PLUGIN_LIMIT_EXCEEDED =
          T.let(
            :plugin_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        PLUGIN_NOT_AVAILABLE =
          T.let(
            :plugin_not_available,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REPOSITORY_LIMIT_EXCEEDED =
          T.let(
            :repository_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REPOSITORY_NOT_AVAILABLE =
          T.let(
            :repository_not_available,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REPOSITORY_READ_ONLY =
          T.let(
            :repository_read_only,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REPOSITORY_RENAMED =
          T.let(
            :repository_renamed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        REPOSITORY_WRITABLE =
          T.let(
            :repository_writable,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CREDENTIAL_AUTH_REQUIRED =
          T.let(
            :credential_auth_required,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CREDENTIAL_HOST_NOT_ALLOWED =
          T.let(
            :credential_host_not_allowed,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CREDENTIAL_HOST_RESTRICTED =
          T.let(
            :credential_host_restricted,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CREDENTIAL_LIMIT_EXCEEDED =
          T.let(
            :credential_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CREDENTIAL_ALREADY_EXISTS =
          T.let(
            :credential_already_exists,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CREDENTIAL_HOST_IN_USE =
          T.let(
            :credential_host_in_use,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CREDENTIAL_READ_ONLY =
          T.let(
            :credential_read_only,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        CLAUDE_TAG_CREDENTIALS_NOT_ENABLED =
          T.let(
            :claude_tag_credentials_not_enabled,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        DOMAIN_LIMIT_EXCEEDED =
          T.let(
            :domain_limit_exceeded,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        DOMAIN_ALREADY_EXISTS =
          T.let(
            :domain_already_exists,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )
        DOMAIN_READ_ONLY =
          T.let(
            :domain_read_only,
            Anthropic::ErrorDetails::ErrorCode::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[Anthropic::ErrorDetails::ErrorCode::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      sig { override.returns(T::Array[Anthropic::ErrorDetails::Variants]) }
      def self.variants
      end

      # Creates a new instance of the variant class whose `error_code` matches the given
      # value, passing the remaining arguments to its constructor.
      sig do
        params(
          error_code: Anthropic::ErrorDetails::ErrorCode::OrSymbol,
          max_side_length_pixels: Integer,
          paths: T::Array[String],
          appeal_url: T.nilable(String),
          unsupported:
            T.nilable(
              T::Array[Anthropic::ThreadUnsupportedFeatureName::OrSymbol]
            ),
          field:
            T.any(
              Anthropic::Organization::WorkspacePolicyField::OrSymbol,
              String,
              T.nilable(String),
              Anthropic::Beta::Organization::BetaWorkspaceChangedConcurrentlyField::OrSymbol
            ),
          workspace_id: String,
          plugin_id: T.any(T.nilable(String), String),
          skill_name: String,
          plugin_version_id: String,
          current_state:
            Anthropic::Beta::Environments::BetaWorkLeaseState::OrHash,
          failed_checks:
            T::Array[
              Anthropic::Beta::Organization::BetaExternalStorageFailedCheck::OrHash
            ],
          ip_range: String,
          min_prefix_length: Integer,
          added: Integer,
          max_changes: Integer,
          removed: Integer,
          max_ranges: Integer,
          current_ip: String,
          setup:
            Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup::OrSymbol,
          slack_channel_id: String,
          plugin_ids: T::Array[String],
          repositories: T::Array[String],
          current_names: T::Hash[Symbol, String],
          credential_id: String,
          domain_id: String
        ).returns(Anthropic::ErrorDetails::Variants)
      end
      def self.new(
        error_code:,
        # The limit the images exceeded: the largest width or height, in pixels, that an
        # image on this request may have.
        max_side_length_pixels: nil,
        # The position of every image over the limit, in the order you sent them, nested
        # blocks included, such as `messages.0.content.1`, or
        # `messages.0.content.1.content.0` for an image in a `tool_result` block.
        paths: nil,
        appeal_url: nil,
        # Each entry names a request field or an organization setting that Threads do not
        # support. On a value you do not recognize, send the full conversation without
        # `thread`.
        unsupported: nil,
        # The request field the broken rule applies to. Other values may be returned.
        field: nil,
        # ID of the Workspace the request created.
        workspace_id: nil,
        plugin_id: nil,
        skill_name: nil,
        plugin_version_id: nil,
        # The lease as the server holds it.
        current_state: nil,
        # One entry for each check that failed.
        failed_checks: nil,
        # The network, normalized.
        ip_range: nil,
        # The shortest prefix accepted for the range's IP version.
        min_prefix_length: nil,
        # The number of ranges the request adds.
        added: nil,
        # The most changes one request can make.
        max_changes: nil,
        # The number of ranges the request removes.
        removed: nil,
        # The most ranges the list can hold.
        max_ranges: nil,
        # The address the request came from.
        current_ip: nil,
        # The input the connector needs: `url_choice`, a choice of URL;
        # `organization_url`, an organization-specific URL; `oauth_client`, the
        # organization's own OAuth client; `install_settings`, a choice of sign-in method
        # or other install settings; `publisher_confirmation`, an owner's confirmation of
        # its unverified publisher; `owner_account`, a signed-in owner's account. Values
        # may be added, and any value means that an owner must enable the connector in
        # claude.ai.
        setup: nil,
        # The identifier of the channel the request set up, starting with `slch_`.
        slack_channel_id: nil,
        # Each identifier of the request that names no Plugin available to the
        # organization, in the order sent.
        plugin_ids: nil,
        # Each such entry as sent, in the order sent.
        repositories: nil,
        # Each such entry as sent, mapped to the repository's current entry.
        current_names: nil,
        # That credential's identifier, starting with `apc_`.
        credential_id: nil,
        # That Bundle Domain's identifier, starting with `apr_`.
        domain_id: nil
      )
      end
    end
  end
end
