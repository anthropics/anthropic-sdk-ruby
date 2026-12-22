# frozen_string_literal: true

module Anthropic
  module Models
    module ErrorDetails
      extend Anthropic::Internal::Type::Union

      discriminator :error_code

      # The tools available after a message exceed a limit on their number or their size.
      variant :available_tools_limit_exceeded, -> { Anthropic::AvailableToolsLimitExceededErrorDetails }

      # The API key belongs to the Claude Code workspace, and the user who created it is no longer a member of the organization or of that workspace.
      variant :claude_code_key_creator_not_member, -> { Anthropic::ClaudeCodeKeyCreatorNotMemberErrorDetails }

      # The request comes from a Claude Code version older than the minimum that the requested model or the organization requires. Update Claude Code, then retry.
      variant :claude_code_version_too_old, -> { Anthropic::ClaudeCodeVersionTooOldErrorDetails }

      # The workspace's customer-managed encryption key is disabled or revoked. Re-enable the key, then retry.
      variant :cmek_key_disabled, -> { Anthropic::CMEKKeyDisabledErrorDetails }

      # The key management service's network access controls blocked the request to the workspace's customer-managed encryption key. The key itself may be healthy.
      variant :cmek_key_network_blocked, -> { Anthropic::CMEKKeyNetworkBlockedErrorDetails }

      # Anthropic has not approved customer-managed encryption keys for the organization, project or user profile this request applies to, or has paused or withdrawn its approval. If you did not expect this, contact Anthropic.
      variant :cmek_not_approved, -> { Anthropic::CMEKNotApprovedErrorDetails }

      # `messages` holds more than one `compaction` block with content. Send only the block the conversation returned last.
      variant :compaction_block_ambiguous, -> { Anthropic::CompactionBlockAmbiguousErrorDetails }

      # The `compaction` block is not the first block of the conversation, or is in a `system` message.
      variant :compaction_block_misplaced, -> { Anthropic::CompactionBlockMisplacedErrorDetails }

      # The `compaction` block's `content` differs from the text its `signature` recorded.
      variant :compaction_content_mismatch, -> { Anthropic::CompactionContentMismatchErrorDetails }

      # The compaction request ends on an `assistant` turn that is not finished.
      variant :compaction_incomplete_turn, -> { Anthropic::CompactionIncompleteTurnErrorDetails }

      # `messages` holds no `user` or `assistant` content to summarize or adopt.
      variant :compaction_nothing_to_summarize, -> { Anthropic::CompactionNothingToSummarizeErrorDetails }

      # The `compaction` block's `signature` does not verify.
      variant :compaction_signature_invalid, -> { Anthropic::CompactionSignatureInvalidErrorDetails }

      # The conversation references more distinct tools than a `compaction` block can record.
      variant :compaction_too_many_tool_references,
              -> { Anthropic::CompactionTooManyToolReferencesErrorDetails }

      # The `compaction` block's `tool_changes` differs from what was returned with the block.
      variant :compaction_tool_changes_mismatch, -> { Anthropic::CompactionToolChangesMismatchErrorDetails }

      # The longest side of one or more images in the request exceeds the image size limit. Scale each image in `paths` so that neither side exceeds `max_side_length_pixels`, or remove it, then retry.
      variant :image_dimensions_too_large, -> { Anthropic::ImageDimensionsTooLargeErrorDetails }

      # The request sets no `inference_geo`, and its workspace has no default inference geo that the request can use. Set `inference_geo` on the request, or set the workspace's default.
      variant :inference_geo_required, -> { Anthropic::InferenceGeoRequiredErrorDetails }

      # One or more images or documents in the request could not be downloaded from their URLs, and trying again is not expected to help. Fix the URL of each block in `paths`, send its content another way, or remove it, then retry.
      variant :media_download_failed, -> { Anthropic::MediaDownloadFailedErrorDetails }

      # The content of one or more images or documents in the request is corrupt, is not the kind of file that the block takes, or cannot be rendered. Replace or remove each block in `paths`, then retry. Token counting stops at the first PDF that fails, and then lists only that block.
      variant :media_processing_failed, -> { Anthropic::MediaProcessingFailedErrorDetails }

      # Anthropic has disabled the organization for trust and safety reasons. An organization disabled for any other reason, such as billing, does not get this code. `appeal_url`, when present, is where the organization can appeal.
      variant :organization_on_hold, -> { Anthropic::OrganizationOnHoldErrorDetails }

      # Anthropic has turned off URL image and document sources, the `web_fetch` tool and `mcp_servers` for the organization, so the request cannot use them.
      variant :organization_url_fetch_disabled, -> { Anthropic::OrganizationURLFetchDisabledErrorDetails }

      # The request body is not valid for its `Content-Encoding`.
      variant :request_body_encoding_invalid, -> { Anthropic::RequestBodyEncodingInvalidErrorDetails }

      # The request's `Content-Encoding` is not supported.
      variant :request_body_encoding_unsupported, -> { Anthropic::RequestBodyEncodingUnsupportedErrorDetails }

      # The request body holds more JSON values than the limit. Each string, number, boolean, null, array and object counts, at any depth; object keys do not. Send a request with fewer values.
      variant :request_json_values_limit_exceeded,
              -> { Anthropic::RequestJSONValuesLimitExceededErrorDetails }

      # The response that `previous_message_id` names has already been continued, and each response can be continued only once. Continue from the Thread's most recent response `id`.
      variant :thread_already_continued, -> { Anthropic::ThreadAlreadyContinuedErrorDetails }

      # Another request is still continuing from the same `previous_message_id`. Wait for it to complete and continue from its response `id`, or replay the full conversation with `thread: {"type": "create"}`.
      variant :thread_continue_in_flight, -> { Anthropic::ThreadContinueInFlightErrorDetails }

      # A field that must stay the same across a Thread's turns differs from the value stored with the Thread; the message names each such field. Send the stored values, or replay the full conversation with `thread: {"type": "create"}` to change them.
      variant :thread_fingerprint_mismatch, -> { Anthropic::ThreadFingerprintMismatchErrorDetails }

      # The request combines `thread` with a request field or an organization setting that Threads do not support; `unsupported`, when present, names it. Send the full conversation without `thread`, or change that field.
      variant :thread_unsupported_request, -> { Anthropic::ThreadUnsupportedRequestErrorDetails }

      # A tool made available in `messages` takes a name that an available tool of another kind, or of another MCP server, already holds.
      variant :tool_name_conflict, -> { Anthropic::ToolNameConflictErrorDetails }

      # A tool change or MCP tool listing references a tool or MCP server that is not defined at that position in the conversation.
      variant :tool_reference_unresolved, -> { Anthropic::ToolReferenceUnresolvedErrorDetails }

      # The request sets `billing_policy.bill_to` to `"user_profile"` but names no user profile. Name the profile to bill in the `anthropic-user-profile-id` header.
      variant :user_profile_required, -> { Anthropic::UserProfileRequiredErrorDetails }

      # Anthropic cannot currently bill the organization linked to the request's user profile, for a reason that lies with that organization's own account. The response does not say what the reason is.
      variant :linked_organization_billing_unavailable,
              -> { Anthropic::LinkedOrganizationBillingUnavailableErrorDetails }

      # The organization linked to the request's user profile has reached a spend limit that it set, or lacks credit for the request. The response does not say which applies.
      variant :linked_organization_spend_limit_reached,
              -> { Anthropic::LinkedOrganizationSpendLimitReachedErrorDetails }

      # The organization can only send requests that are billed to a customer through Linked billing. This request doesn't bill a user profile, or it bills one that's linked to the organization itself. Set `billing_policy.bill_to` to `"user_profile"` and name the customer's user profile in the `anthropic-user-profile-id` header.
      variant :linked_billing_required, -> { Anthropic::LinkedBillingRequiredErrorDetails }

      # An admin of the organization has turned off URL sources in the Console, so the request cannot give an image or document by URL.
      variant :organization_media_urls_disabled, -> { Anthropic::OrganizationMediaURLsDisabledErrorDetails }

      # The customer that the request's user profile represents has not authorized the caller to bill them, or the authorization that the request's credential uses has ended. The response does not say which applies.
      variant :user_profile_billing_not_authorized,
              -> { Anthropic::UserProfileBillingNotAuthorizedErrorDetails }

      # The request's user profile cannot be billed. The response gives no more specific error code and does not say what the reason is.
      variant :user_profile_not_billable, -> { Anthropic::UserProfileNotBillableErrorDetails }

      # No usable Thread state was found for `previous_message_id`. Replay the full conversation with `thread: {"type": "create"}` to start a new Thread.
      variant :thread_not_found, -> { Anthropic::ThreadNotFoundErrorDetails }

      # A custom skill the request names is stored under an encryption key state the workspace cannot currently decrypt.
      variant :skill_read_blocked_undecryptable, -> { Anthropic::SkillReadBlockedUndecryptableErrorDetails }

      # The compressed request body exceeds the request size limit once decoded.
      variant :request_body_too_large_after_decoding,
              -> { Anthropic::RequestBodyTooLargeAfterDecodingErrorDetails }

      # The organization has reached the spend limit of its contract.
      variant :contract_spend_limit_reached, -> { Anthropic::ContractSpendLimitReachedErrorDetails }

      # The organization has crossed the monthly API usage threshold of its API tier.
      variant :enforced_spend_limit_reached, -> { Anthropic::EnforcedSpendLimitReachedErrorDetails }

      # The request would exceed a ramp limit, which caps how fast usage can grow. Retry after the time in the `retry-after` header.
      variant :ramp_limit_exceeded, -> { Anthropic::RampLimitExceededErrorDetails }

      # The request's JSON schemas can't be compiled now, usually because the organization reached its schema compilation limit. Retry after the time in the `retry-after` header.
      variant :schema_compilation_rate_limit_exceeded,
              -> { Anthropic::SchemaCompilationRateLimitExceededErrorDetails }

      # The workspace's customer-managed encryption key could not be reached. Retry the request; if this continues, check that the key is available in your key management service, or contact Anthropic support.
      variant :cmek_key_unreachable, -> { Anthropic::CMEKKeyUnreachableErrorDetails }

      # This workspace's storage isn't ready. Try again in a minute. If it still isn't ready after 10 minutes, check its status under Storage destinations in the Claude Console, then contact your Anthropic account team.
      variant :storage_not_ready, -> { Anthropic::StorageNotReadyErrorDetails }

      # The compaction could not be completed for a transient server reason. Retry the request.
      variant :compaction_unavailable, -> { Anthropic::CompactionUnavailableErrorDetails }

      # The request's PDFs hold too much text, or its cited documents and web search results could be split into too many sentences. Send less text.
      variant :document_text_limit_exceeded, -> { Anthropic::DocumentTextLimitExceededErrorDetails }

      # The request's Workspace has Human Review turned off, and this operation is not available there. Use a Workspace with Human Review on.
      variant :workspace_human_review_disabled, -> { Anthropic::WorkspaceHumanReviewDisabledErrorDetails }

      # The organization's file storage quota is exhausted. Delete files to free up space, then retry the upload.
      variant :storage_quota_exceeded, -> { Anthropic::StorageQuotaExceededErrorDetails }

      # The file has `downloadable: false`. Only files generated by a tool, such as the code execution tool, can be downloaded.
      variant :file_not_downloadable, -> { Anthropic::FileNotDownloadableErrorDetails }

      # The file's `expires_at` has passed, so its content is no longer available.
      variant :file_expired, -> { Anthropic::FileExpiredErrorDetails }

      # The workspace's encryption settings could not be read, so the request was refused. Retry in a few minutes.
      variant :cmek_context_unavailable, -> { Anthropic::CMEKContextUnavailableErrorDetails }

      # The organization has reached its limit of active API keys.
      variant :org_api_key_limit_exceeded, -> { Anthropic::Organization::OrgAPIKeyLimitExceededErrorDetails }

      # The workspace has reached its limit of active API keys.
      variant :workspace_api_key_limit_exceeded,
              -> { Anthropic::Organization::WorkspaceAPIKeyLimitExceededErrorDetails }

      # The API could not confirm that this request came from your organization, so it refused a change to an API key. If you were updating an API key, the key did not change. If you were archiving a service account, it is archived, but some of its API keys are not. If you were removing a user, they are still a member, but they may be signed out and some of their API keys may be turned off. It is safe to send the same request again. If the error continues, contact Anthropic support and give them the `request_id` from this response.
      variant :api_key_requester_unconfirmed, -> { Anthropic::APIKeyRequesterUnconfirmedErrorDetails }

      # The request came from a Claude sandbox with restricted network access, which is not allowed to make this request. Send it from outside the sandbox, or from a sandbox with unrestricted network access.
      variant :sandbox_egress_restricted, -> { Anthropic::SandboxEgressRestrictedErrorDetails }

      # The request depends on a user profile that does not exist in the organization or is no longer active. The request either names this user profile by ID, or names a resource, such as an External Key, that is bound to it.
      variant :user_profile_not_found, -> { Anthropic::UserProfileNotFoundErrorDetails }

      # The External Key can't be deleted or reconfigured while the organization's Workspace Policy lists it as an allowed key.
      variant :external_key_in_workspace_policy,
              -> { Anthropic::Organization::ExternalKeyInWorkspacePolicyErrorDetails }

      # The email address already belongs to a user in the organization. The message names the user.
      variant :already_member, -> { Anthropic::Organization::AlreadyMemberErrorDetails }

      # The email address's domain is not one of the verified domains of the organization's parent organization.
      variant :cannot_invite_emails_with_unverified_domains,
              -> { Anthropic::Organization::CannotInviteEmailsWithUnverifiedDomainsErrorDetails }

      # The organization restricts invites to an allowed list of email domains, and the list is empty or does not include the email address's domain.
      variant :email_domain_not_allowed, -> { Anthropic::Organization::EmailDomainNotAllowedErrorDetails }

      # A pending invite already exists for the email address. The message names the invite.
      variant :invite_already_exists, -> { Anthropic::Organization::InviteAlreadyExistsErrorDetails }

      # The organization has reached the member limit that Anthropic set for it. Pending invites count toward the limit.
      variant :org_member_limit_exceeded, -> { Anthropic::OrgMemberLimitExceededErrorDetails }

      # A role attached to an RBAC Group in the request grants owner access, so this API does not add members to that group (directly or through an invite), remove its members, or delete it. Make the change in the organization's admin settings in Claude.
      variant :rbac_group_grants_owner_access,
              -> { Anthropic::Organization::RBACGroupGrantsOwnerAccessErrorDetails }

      # The API could not finish checking whether an RBAC Group in the request grants owner access, so it made no change. Retrying the same request will not help. Make the change in the organization's admin settings in Claude.
      variant :rbac_group_owner_access_unconfirmed,
              -> { Anthropic::Organization::RBACGroupOwnerAccessUnconfirmedErrorDetails }

      # The user is the organization's only member. Add another member before removing this one.
      variant :cannot_remove_last_member, -> { Anthropic::Organization::CannotRemoveLastMemberErrorDetails }

      # Another change to the organization's members is in progress. Retry the request once it completes.
      variant :concurrent_membership_change, -> { Anthropic::ConcurrentMembershipChangeErrorDetails }

      # The External Key failed Anthropic's validation, so the request was refused. The message gives the reason, if there is one.
      variant :external_key_validation_failed,
              -> { Anthropic::Organization::ExternalKeyValidationFailedErrorDetails }

      # Anthropic's validation of the External Key did not finish in time, so the request was refused. Wait a moment, then send the request again.
      variant :external_key_validation_timed_out,
              -> { Anthropic::Organization::ExternalKeyValidationTimedOutErrorDetails }

      # After this request, the External Key and the Workspace would not have the same user profile. A key and its Workspace must have the same user profile, or both have none.
      variant :key_profile_mismatch, -> { Anthropic::Organization::KeyProfileMismatchErrorDetails }

      # The request breaks the organization's Workspace Policy. The message says which rule it broke; an organization admin can see and change the policy in the Console.
      variant :workspace_policy_violation,
              -> { Anthropic::Organization::WorkspacePolicyViolationErrorDetails }

      # The external key changed while the request was validating it. Send the request again.
      variant :external_key_changed, -> { Anthropic::Organization::ExternalKeyChangedErrorDetails }

      # The Workspace was created, but some of what the request asked for did not take effect, or may not have. Don't send the create again. The error's `message` says what to do with the Workspace at `workspace_id`.
      variant :workspace_created_incomplete,
              -> { Anthropic::Organization::WorkspaceCreatedIncompleteErrorDetails }

      # The organization has a Business Associate Agreement (BAA), which does not cover Enterprise Frontier Safeguards, so the request changed nothing. Make the change in the Claude Console and confirm that no protected health information (PHI) will be sent to the Workspace.
      variant :baa_confirmation_required, -> { Anthropic::Organization::BAAConfirmationRequiredErrorDetails }

      # The Workspace's storage and its user profile don't match: the Workspace and its storage must have the same user profile, or both have none.
      variant :storage_profile_mismatch, -> { Anthropic::Organization::StorageProfileMismatchErrorDetails }

      # An earlier delete of a user profile removed it from the Workspace, and a user profile can't be attached to that Workspace again. Create a new Workspace for the user profile.
      variant :user_profile_cleared, -> { Anthropic::Organization::UserProfileClearedErrorDetails }

      # Some of the request's changes may have been saved and others not. Send the same request again to finish it; changes already saved aren't repeated.
      variant :change_outcome_unknown, -> { Anthropic::ChangeOutcomeUnknownErrorDetails }

      # The Workspace was archived, but External Storage was attached to it during the archive and is still attached. To detach it, archive the Workspace again as a caller with the `data-controls:external-storage:attach` permission.
      variant :storage_attached_during_archive,
              -> { Anthropic::Organization::StorageAttachedDuringArchiveErrorDetails }

      # The workspace has reached the member limit that Anthropic set for it.
      variant :workspace_member_limit_exceeded,
              -> { Anthropic::Organization::WorkspaceMemberLimitExceededErrorDetails }

      # The Compliance API can't be disabled because the organization has a feature that requires it. The error message says which feature. For help, contact Anthropic support.
      variant :compliance_api_in_use, -> { Anthropic::Organization::ComplianceAPIInUseErrorDetails }

      # The endpoint does not support the organization's type. Each endpoint's description says which organization types it supports.
      variant :organization_type_not_supported, -> { Anthropic::OrganizationTypeNotSupportedErrorDetails }

      # The endpoint serves only organizations that belong to a parent organization, and this organization belongs to none.
      variant :parent_organization_required, -> { Anthropic::ParentOrganizationRequiredErrorDetails }

      # No RBAC Role with this ID was found.
      variant :rbac_role_not_found, -> { Anthropic::RBACRoleNotFoundErrorDetails }

      # The request's `Content-Type` header names a charset other than UTF-8, ISO-8859-1 or US-ASCII. Send the request with no charset, or with one of these.
      variant :unsupported_charset, -> { Anthropic::UnsupportedCharsetErrorDetails }

      # The marketplace already holds this name. `plugin_id` is the Plugin that holds it, and can be absent.
      variant :plugin_name_taken, -> { Anthropic::Organization::PluginNameTakenErrorDetails }

      # One of the Plugin's skills has the name of an organization skill that this API does not list. `skill_name` is that name.
      variant :skill_name_taken, -> { Anthropic::SkillNameTakenErrorDetails }

      # The Plugin version was stored but is not yet usable in claude.ai. `plugin_id` and `plugin_version_id` identify what was stored.
      variant :registration_pending, -> { Anthropic::Organization::RegistrationPendingErrorDetails }

      # The version in `plugin_version_id` did not pass its content scan, so it cannot be served.
      variant :scan_failed, -> { Anthropic::Organization::ScanFailedErrorDetails }

      # The content scan of the version in `plugin_version_id` is still running. Retry once the scan finishes.
      variant :scan_pending, -> { Anthropic::Organization::ScanPendingErrorDetails }

      # The model does not accept the name of an MCP server that the request names, in `mcp_servers` or in an `mcp_tool_use` block. Rename the server everywhere the request names it, then retry.
      variant :mcp_server_name_invalid, -> { Anthropic::BetaMCPServerNameInvalidErrorDetails }

      # The request differs from the paused request in a field that it must keep, or the blocks you appended are not the complete blocks returned before the pause. The message names the first field that differs. Send the same value, or the complete blocks.
      variant :resumption_request_changed, -> { Anthropic::Beta::BetaResumptionRequestChangedErrorDetails }

      # `resumption.token` is malformed or was not issued by Anthropic. Send the token from the paused response, unchanged.
      variant :resumption_token_invalid, -> { Anthropic::Beta::BetaResumptionTokenInvalidErrorDetails }

      # With `resumption` enabled, only a token can continue this response. Send the token from the paused response. If it has no token, start a new turn or disable `resumption`.
      variant :resumption_token_required, -> { Anthropic::Beta::BetaResumptionTokenRequiredErrorDetails }

      # The request could not continue from `resumption.token`. To start a new turn, remove the token and the blocks you appended, or on a Thread, create a new Thread.
      variant :resumption_token_unusable, -> { Anthropic::Beta::BetaResumptionTokenUnusableErrorDetails }

      # An admin of the organization has turned off MCP servers in the Console, so the request cannot use `mcp_servers`.
      variant :organization_mcp_servers_disabled,
              -> { Anthropic::BetaOrganizationMCPServersDisabledErrorDetails }

      # The server cannot check `resumption.token`, for a temporary reason. The token stays usable. Send the same request again.
      variant :resumption_token_check_unavailable,
              -> { Anthropic::Beta::BetaResumptionTokenCheckUnavailableErrorDetails }

      # Anthropic has turned off creating environments for this organization. Existing environments still work.
      variant :environment_create_disabled, -> { Anthropic::Beta::BetaEnvironmentCreateDisabledErrorDetails }

      # The environment is archived, so it cannot be updated.
      variant :environment_archived, -> { Anthropic::Beta::BetaEnvironmentArchivedErrorDetails }

      # `config.type` differs from the environment's stored type, which cannot change after creation.
      variant :invalid_config_type_change, -> { Anthropic::Beta::BetaInvalidConfigTypeChangeErrorDetails }

      # Anthropic has turned off updating environments for this organization. Existing environments still work as they are.
      variant :environment_update_disabled, -> { Anthropic::Beta::BetaEnvironmentUpdateDisabledErrorDetails }

      # `expected_last_heartbeat` does not match the stored heartbeat, so another worker may hold the lease.
      variant :heartbeat_precondition_failed,
              -> { Anthropic::Beta::Environments::BetaHeartbeatPreconditionFailedErrorDetails }

      # `metadata` has too many keys, a key or value that is too long, or a reserved key. The message names each problem.
      variant :invalid_metadata, -> { Anthropic::Beta::BetaInvalidMetadataErrorDetails }

      # One of the organization's approvals from Anthropic could not be read right now, so nothing was done. Retry, after the `Retry-After` delay if the response gives one.
      variant :authorization_check_unavailable,
              -> { Anthropic::Beta::BetaAuthorizationCheckUnavailableErrorDetails }

      # No version of an eligibility list that the organization can read has this ID.
      variant :eligibility_list_not_found,
              -> { Anthropic::Beta::UserProfiles::BetaEligibilityListNotFoundErrorDetails }

      # The version's file has been retired. List the versions again and download the newest.
      variant :eligibility_list_file_retired,
              -> { Anthropic::Beta::UserProfiles::BetaEligibilityListFileRetiredErrorDetails }

      # Anthropic has not approved External Storage for the organization, for the Workspace or, for storage bound to a user profile, for that user profile. Contact your Anthropic account team.
      variant :grant_required, -> { Anthropic::Beta::Organization::BetaGrantRequiredErrorDetails }

      # The feature isn't offered to this organization. The error's `message` names the kind of organization or, when it names none, says to contact your Anthropic account team.
      variant :organization_not_eligible, -> { Anthropic::Beta::BetaOrganizationNotEligibleErrorDetails }

      # The request can't use External Storage on this cloud provider. The error's message says why.
      variant :provider_not_allowed, -> { Anthropic::Beta::Organization::BetaProviderNotAllowedErrorDetails }

      # `provider_config.region` is not a region where External Storage is available.
      variant :unsupported_region, -> { Anthropic::Beta::Organization::BetaUnsupportedRegionErrorDetails }

      # The organization already has External Storage for this bucket that it has not deleted. List the organization's External Storage to find it.
      variant :storage_already_registered,
              -> { Anthropic::Beta::Organization::BetaStorageAlreadyRegisteredErrorDetails }

      # On Claude Platform on AWS, the External Storage ID in the request is neither a bucket ARN nor an `estrg_` ID, or is the `estrg_` ID of AWS storage. Name AWS storage by its bucket ARN, `arn:<partition>:s3:::<bucket_name>`, which responses return as its `id`.
      variant :invalid_storage_arn, -> { Anthropic::Beta::Organization::BetaInvalidStorageARNErrorDetails }

      # The External Storage is `active` or `draining`, so this delete didn't erase it. The message says what to do next. On `draining` storage this delete may have started a removal that can't be undone: get the storage and read `status.removal_started`.
      variant :external_storage_in_use,
              -> { Anthropic::Beta::Organization::BetaExternalStorageInUseErrorDetails }

      # The External Storage can't be deleted while an Enterprise Frontier Safeguards workspace policy lists it as allowed storage.
      variant :external_storage_in_workspace_policy,
              -> { Anthropic::Beta::Organization::BetaExternalStorageInWorkspacePolicyErrorDetails }

      # The External Storage failed verification, so the request changed nothing. `failed_checks` lists what to fix.
      variant :storage_verification_failed,
              -> { Anthropic::Beta::Organization::BetaStorageVerificationFailedErrorDetails }

      # The organization has no active External Key with this ID. The message names the field.
      variant :external_key_not_found, -> { Anthropic::BetaExternalKeyNotFoundErrorDetails }

      # The External Key is held by a key management service that this endpoint does not take. The message names the field and the service it takes.
      variant :external_key_provider_mismatch, -> { Anthropic::BetaExternalKeyProviderMismatchErrorDetails }

      # The organization has not proved that it owns the Google Cloud project that holds the key or bucket. The message names the field.
      variant :gcp_project_not_verified, -> { Anthropic::BetaGCPProjectNotVerifiedErrorDetails }

      # The request names a region code that the control does not take from this organization. The message names the field.
      variant :region_not_supported, -> { Anthropic::BetaRegionNotSupportedErrorDetails }

      # Anthropic has not approved keeping data in a customer-owned storage bucket for the organization, project or user profile this request applies to, or has paused or withdrawn its approval. If you did not expect this, contact Anthropic.
      variant :storage_not_approved, -> { Anthropic::BetaStorageNotApprovedErrorDetails }

      # Another organization has data controls turned on for this Google Cloud project, or turned them off recently. The message says how long to wait.
      variant :gcp_project_controlled_by_another_organization,
              -> { Anthropic::BetaGCPProjectControlledByAnotherOrganizationErrorDetails }

      # The bucket is already in use, or was in use recently. Name a different bucket.
      variant :storage_in_use, -> { Anthropic::BetaStorageInUseErrorDetails }

      # The member is the organization's primary owner, whom no API key or token can sign out.
      variant :cannot_sign_out_primary_owner,
              -> { Anthropic::Beta::Organization::BetaCannotSignOutPrimaryOwnerErrorDetails }

      # The member is the user the API key or token belongs to.
      variant :cannot_sign_out_self, -> { Anthropic::Beta::Organization::BetaCannotSignOutSelfErrorDetails }

      # The beta that the endpoint requires is not enabled for the organization. The message names the beta value.
      variant :organization_not_enrolled_in_beta,
              -> { Anthropic::BetaOrganizationNotEnrolledInBetaErrorDetails }

      # The member has the `managed` role, and this API key or token cannot sign them out. The error message says which keys and tokens can.
      variant :cannot_sign_out_managed_member,
              -> { Anthropic::Beta::Organization::BetaCannotSignOutManagedMemberErrorDetails }

      # The member is a membership admin, and the person the API key or token belongs to is not allowed to sign out membership admins.
      variant :cannot_sign_out_membership_admin,
              -> { Anthropic::Beta::Organization::BetaCannotSignOutMembershipAdminErrorDetails }

      # The member is an owner or has owner permissions, and this API key or token cannot sign them out. In a Claude Enterprise organization, an API key with the `write:members` scope can.
      variant :cannot_sign_out_owner, -> { Anthropic::Beta::Organization::BetaCannotSignOutOwnerErrorDetails }

      # This OAuth token cannot sign out a membership admin or a member whose roles grant owner, user management, or identity and access management.
      variant :cannot_sign_out_privileged_member,
              -> { Anthropic::Beta::Organization::BetaCannotSignOutPrivilegedMemberErrorDetails }

      # Turning human review off needs Anthropic's approval for the organization, and the organization doesn't have it. Contact Anthropic support to request approval.
      variant :approval_required, -> { Anthropic::Beta::BetaApprovalRequiredErrorDetails }

      # External Storage isn't available for this Workspace, so only `internal` storage is accepted. The error's `message` says why.
      variant :external_storage_not_available,
              -> { Anthropic::Beta::Organization::BetaExternalStorageNotAvailableErrorDetails }

      # Human review can't be set as requested on this Workspace, so the request changed nothing. The error's `message` says what to do instead.
      variant :human_review_not_available, -> { Anthropic::Beta::BetaHumanReviewNotAvailableErrorDetails }

      # The request would leave the Workspace with `inference_data_privacy.safeguards_storage` set to External Storage and `inference_data_privacy.human_review` enabled. Anthropic doesn't offer human review of data in a customer's own storage. Set `human_review` to `disabled`, or `safeguards_storage` to `internal`.
      variant :human_review_on_with_external_storage,
              -> { Anthropic::Beta::Organization::BetaHumanReviewOnWithExternalStorageErrorDetails }

      # Anthropic has no room for this External Storage at the moment. Contact your Anthropic account team.
      variant :storage_capacity_reached,
              -> { Anthropic::Beta::Organization::BetaStorageCapacityReachedErrorDetails }

      # This External Storage can't be attached to the setting named in `field`. The error's `message` says why.
      variant :storage_not_attachable,
              -> { Anthropic::Beta::Organization::BetaStorageNotAttachableErrorDetails }

      # The request would leave the Workspace with `inference_data_privacy.human_review` disabled and `inference_data_privacy.transcripts_storage` not set to External Storage. With human review disabled, the organization reviews its own flagged requests, and for this Workspace it can receive them only in that storage.
      variant :transcripts_storage_required,
              -> { Anthropic::Beta::Organization::BetaTranscriptsStorageRequiredErrorDetails }

      # The Workspace has reached its limit of 100 different External Storage resources attached over its lifetime. Detached storage counts toward the limit until it is deleted.
      variant :storage_attach_limit_reached,
              -> { Anthropic::Beta::Organization::BetaStorageAttachLimitReachedErrorDetails }

      # This storage is bound to a different user profile from storage the Workspace has attached, or from active or draining storage it once had for safeguards data. Detaching storage the Workspace uses only for transcripts clears this. Detaching safeguards storage doesn't, so use a new Workspace instead.
      variant :storage_profile_still_required,
              -> { Anthropic::Beta::Organization::BetaStorageProfileStillRequiredErrorDetails }

      # Another request changed this storage setting while this one was running, so this request left it as it is. Read the Workspace and send the request again if you still want the change.
      variant :storage_changed_concurrently,
              -> { Anthropic::Beta::Organization::BetaStorageChangedConcurrentlyErrorDetails }

      # Another request changed the Workspace, so this request left the setting named in `field` as it is. The error's `message` says which of this request's other changes are in place. Read the Workspace and send the request again if you still want the change.
      variant :workspace_changed_concurrently,
              -> { Anthropic::Beta::Organization::BetaWorkspaceChangedConcurrentlyErrorDetails }

      # The organization's IP allowlist is enforced, and the request came from an address outside it or from an unknown address.
      variant :ip_not_in_allowed_range, -> { Anthropic::BetaIPNotInAllowedRangeErrorDetails }

      # The list cannot be empty while it is enforced. Add a range, or turn enforcement off first.
      variant :ip_allowlist_cannot_remove_last_range,
              -> { Anthropic::Beta::Organization::BetaIPAllowlistCannotRemoveLastRangeErrorDetails }

      # Two elements of `ip_ranges` are the same network.
      variant :ip_allowlist_duplicate_range,
              -> { Anthropic::Beta::Organization::BetaIPAllowlistDuplicateRangeErrorDetails }

      # A range the request adds is broader than the API accepts.
      variant :ip_allowlist_range_too_broad,
              -> { Anthropic::Beta::Organization::BetaIPAllowlistRangeTooBroadErrorDetails }

      # The request adds and removes more ranges than one request can. Make the change over several requests.
      variant :ip_allowlist_too_many_changes,
              -> { Anthropic::Beta::Organization::BetaIPAllowlistTooManyChangesErrorDetails }

      # The list would grow past the most ranges it can hold.
      variant :ip_allowlist_too_many_ranges,
              -> { Anthropic::Beta::Organization::BetaIPAllowlistTooManyRangesErrorDetails }

      # The list is enforced, and the new list leaves out the address the request came from.
      variant :ip_allowlist_would_lock_out,
              -> { Anthropic::Beta::Organization::BetaIPAllowlistWouldLockOutErrorDetails }

      # Anthropic sets this organization's IP allowlist, so only Anthropic support can change it.
      variant :ip_allowlist_changes_disabled,
              -> { Anthropic::Beta::Organization::BetaIPAllowlistChangesDisabledErrorDetails }

      # Other changes to the organization were in progress, so nothing was saved. Repeat the request.
      variant :ip_allowlist_busy, -> { Anthropic::Beta::Organization::BetaIPAllowlistBusyErrorDetails }

      # The list has changed since `ip_ranges_version` was read, so nothing was saved. Read the list again.
      variant :ip_allowlist_version_mismatch,
              -> { Anthropic::Beta::Organization::BetaIPAllowlistVersionMismatchErrorDetails }

      # The requested page of the report has more usage than one page can hold. Send a lower `limit` and page through the rest.
      variant :report_page_too_large, -> { Anthropic::Beta::BetaReportPageTooLargeErrorDetails }

      # A day in the report has usage in more groups than the report can return. The error message names the endpoint to use instead.
      variant :too_many_report_groups, -> { Anthropic::Beta::BetaTooManyReportGroupsErrorDetails }

      # The organization cannot retrieve, set or delete spend limits with an Admin API credential.
      variant :spend_limits_admin_api_writes_not_enabled,
              -> { Anthropic::Beta::Organization::BetaSpendLimitsAdminAPIWritesNotEnabledErrorDetails }

      # The organization has more connectors than this endpoint can list or, with the `enabled` filter, more connector tool restrictions than it can filter by, and retrying will not help. The message says whether listing without `enabled` will.
      variant :too_many_connectors, -> { Anthropic::Beta::Organization::BetaTooManyConnectorsErrorDetails }

      # There are more connector requests than this endpoint can read in one call, and retrying will not help. The message says which filter, if any, narrows the call.
      variant :too_many_connector_requests,
              -> { Anthropic::Beta::Organization::BetaTooManyConnectorRequestsErrorDetails }

      # The organization enabled this connector earlier and has since removed it, and only an owner in claude.ai can enable it again, which approves the Connector Request.
      variant :connector_previously_removed,
              -> { Anthropic::Beta::Organization::BetaConnectorPreviouslyRemovedErrorDetails }

      # The Connector Request was denied and no member is waiting on it, so it cannot be approved. Enable the connector in claude.ai's settings, or remove any Connector Request Block and approve after a member asks again.
      variant :connector_request_denied,
              -> { Anthropic::Beta::Organization::BetaConnectorRequestDeniedErrorDetails }

      # Enabling the connector needs input that only claude.ai's settings can take, so it cannot be enabled through this API. An owner who enables it in claude.ai approves the Connector Request.
      variant :connector_requires_setup,
              -> { Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails }

      # The connector cannot be enabled for the organization, through this API or in claude.ai: for example, the connector directory no longer lists it or does not offer it to the organization. Deny the Connector Request so that the members waiting on it are answered.
      variant :connector_unavailable,
              -> { Anthropic::Beta::Organization::BetaConnectorUnavailableErrorDetails }

      # The organization must accept legal terms each time it enables a connector, which only a signed-in owner can do, so the connector cannot be enabled through this API. An owner who enables it in claude.ai approves the Connector Request.
      variant :legal_attestation_required, -> { Anthropic::Beta::BetaLegalAttestationRequiredErrorDetails }

      # The connector was enabled and the Connector Request approved, but its Connector Request Block could not be removed. Repeat the request, or delete the block, to finish.
      variant :block_not_removed, -> { Anthropic::Beta::Organization::BetaBlockNotRemovedErrorDetails }

      # The Connector Request is already approved and no member is waiting on it, so it cannot be denied. Set a Connector Request Block if members should not be able to ask for the connector again.
      variant :connector_request_approved,
              -> { Anthropic::Beta::Organization::BetaConnectorRequestApprovedErrorDetails }

      # The members waiting on the connector were denied, but the Connector Request Block could not be recorded. Repeat the request to finish.
      variant :block_not_recorded, -> { Anthropic::Beta::Organization::BetaBlockNotRecordedErrorDetails }

      # The tag key accepts any value, so this API does not list its values or add values to it. An owner can switch it to a list in claude.ai's settings.
      variant :tag_key_not_list, -> { Anthropic::Beta::Organization::Apps::BetaTagKeyNotListErrorDetails }

      # A tag value is not a string of 1 to 256 characters with no leading or trailing whitespace, no `anthropic:` prefix in any letter case, and no control, line-break, invisible or blank-looking characters. A project's tags also take `null`, which removes a key's value.
      variant :invalid_tag_value, -> { Anthropic::Beta::BetaInvalidTagValueErrorDetails }

      # The tag key is archived. Values cannot be added to it, and a project's value for it can only be removed or sent back unchanged.
      variant :tag_key_archived, -> { Anthropic::Beta::Organization::Apps::BetaTagKeyArchivedErrorDetails }

      # The tag key already has the maximum number of active values on its list. Archive values in claude.ai's settings first.
      variant :too_many_listed_tag_values,
              -> { Anthropic::Beta::Organization::Apps::BetaTooManyListedTagValuesErrorDetails }

      # The tag key accepts any value except the archived values on its list, and this is one of them, so only a project that already has it can keep it. Use another value.
      variant :tag_value_archived,
              -> { Anthropic::Beta::Organization::Apps::BetaTagValueArchivedErrorDetails }

      # The tag key accepts only its active listed values, or the value the project already has. Add the value to the list first; an archived value must be made active again in claude.ai's settings.
      variant :tag_value_not_on_list,
              -> { Anthropic::Beta::Organization::Apps::BetaTagValueNotOnListErrorDetails }

      # The tag key accepts any value and has reached its limit of different values that are not on its list. Use a value it has had before, use another tag key, or have an owner switch it to a list in claude.ai's settings and add the value to the list.
      variant :too_many_unlisted_tag_values,
              -> { Anthropic::Beta::Organization::Apps::BetaTooManyUnlistedTagValuesErrorDetails }

      # A key in `tags` does not exactly match the name of one of the organization's tag keys (case-sensitive).
      variant :unknown_tag_key, -> { Anthropic::Beta::Organization::Apps::BetaUnknownTagKeyErrorDetails }

      # The request body did not finish arriving in time, so nothing was done. Send a smaller body, or send it over a faster connection.
      variant :request_body_timeout, -> { Anthropic::BetaRequestBodyTimeoutErrorDetails }

      # The organization has reached its limit of settings documents, counting unused ones. An owner can remove unused documents in claude.ai. Deleting a group's settings or clearing the default settings also frees a document, if nothing else uses it. None of these works once the organization has also reached its settings history limit.
      variant :settings_document_limit_exceeded,
              -> { Anthropic::Beta::Organization::ClaudeCode::BetaSettingsDocumentLimitExceededErrorDetails }

      # The organization has reached its settings history limit, a cap on stored versions of its settings documents. Nothing in the API or claude.ai lowers the count, so contact support. Creating or deleting group settings, creating or clearing the default settings, and reordering are refused. Changing the mode still works, unless it would copy the organization settings into a new default.
      variant :settings_history_limit_exceeded,
              -> { Anthropic::Beta::Organization::ClaudeCode::BetaSettingsHistoryLimitExceededErrorDetails }

      # This stored settings document currently cannot be read or replaced. Contact support, or, if you no longer need these settings, delete the group's settings or clear the default.
      variant :cmek_feature_unsupported,
              -> { Anthropic::Beta::Organization::ClaudeCode::BetaCMEKFeatureUnsupportedErrorDetails }

      # This RBAC Group has no Claude Code managed settings.
      variant :rbac_group_managed_settings_not_found,
              -> {
                Anthropic::Beta::Organization::ClaudeCode::BetaRBACGroupManagedSettingsNotFoundErrorDetails
              }

      # The RBAC Group order already has the most groups allowed. Delete another group's settings first.
      variant :rbac_group_order_limit_exceeded,
              -> { Anthropic::Beta::Organization::ClaudeCode::BetaRBACGroupOrderLimitExceededErrorDetails }

      # The RBAC Group is not one of the organization's groups.
      variant :rbac_group_not_found, -> { Anthropic::Beta::Organization::BetaRBACGroupNotFoundErrorDetails }

      # The request set the channel up, and `settings` was then refused. The channel stays set up with every setting unset.
      variant :slack_channel_set_up_settings_refused,
              -> { Anthropic::Beta::Organization::BetaSlackChannelSetUpSettingsRefusedErrorDetails }

      # The API key lacks the scope the request needs: `read:claude_tag` for a read, `write:claude_tag` for a change.
      variant :api_key_scope_missing, -> { Anthropic::Beta::Organization::BetaAPIKeyScopeMissingErrorDetails }

      # Changes through the Claude Tag API are not enabled for the organization.
      variant :claude_tag_writes_not_enabled,
              -> { Anthropic::Beta::Organization::BetaClaudeTagWritesNotEnabledErrorDetails }

      # The organization's compliance configuration does not let Claude Tag store anything new.
      variant :compliance_configuration_restricted,
              -> { Anthropic::Beta::Organization::BetaComplianceConfigurationRestrictedErrorDetails }

      # The credential is not a scoped API key that is bound at the organization level.
      variant :organization_level_scoped_api_key_required,
              -> { Anthropic::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredErrorDetails }

      # `settings.environment_id` names no Environment within the organization's reach.
      variant :environment_not_found, -> { Anthropic::Beta::BetaEnvironmentNotFoundErrorDetails }

      # `settings.environment_id` names no Environment within the organization's reach, and the request had set the channel up by then. The channel stays set up with every setting unset.
      variant :slack_channel_set_up_environment_not_found,
              -> { Anthropic::Beta::Organization::BetaSlackChannelSetUpEnvironmentNotFoundErrorDetails }

      # The request set the channel up, and something else then changed the channel or removed it. Nothing of `settings` was stored.
      variant :slack_channel_set_up_settings_conflict,
              -> { Anthropic::Beta::Organization::BetaSlackChannelSetUpSettingsConflictErrorDetails }

      # The organization has reached the limit on Bundles.
      variant :bundle_limit_exceeded,
              -> { Anthropic::Beta::Organization::BetaBundleLimitExceededErrorDetails }

      # The request is not supported for an organization that may use customer-managed encryption keys.
      variant :cmek_not_ruled_out, -> { Anthropic::BetaCMEKNotRuledOutErrorDetails }

      # The request is not supported for an organization that uses customer-managed encryption keys.
      variant :cmek_operation_unsupported, -> { Anthropic::BetaCMEKOperationUnsupportedErrorDetails }

      # Remote sessions are not enabled for the organization.
      variant :remote_sessions_not_enabled, -> { Anthropic::BetaRemoteSessionsNotEnabledErrorDetails }

      # The Bundle has an attachment this API does not support editing, so the Bundle can be changed only in claude.ai.
      variant :bundle_attachment_not_supported,
              -> { Anthropic::Beta::Organization::BetaBundleAttachmentNotSupportedErrorDetails }

      # This Bundle is managed in claude.ai and can't be changed through the API.
      variant :bundle_on_call, -> { Anthropic::Beta::Organization::BetaBundleOnCallErrorDetails }

      # The update adds an entry, and the list would hold more distinct entries than the limit.
      variant :plugin_limit_exceeded,
              -> { Anthropic::Beta::Organization::BetaPluginLimitExceededErrorDetails }

      # The update adds a Plugin that is not available to the organization.
      variant :plugin_not_available, -> { Anthropic::Beta::Organization::BetaPluginNotAvailableErrorDetails }

      # The update adds an entry, and the request or the Bundle would hold more than the limit.
      variant :repository_limit_exceeded,
              -> { Anthropic::Beta::Organization::BetaRepositoryLimitExceededErrorDetails }

      # An added entry names nothing available to the organization.
      variant :repository_not_available,
              -> { Anthropic::Beta::Organization::BetaRepositoryNotAvailableErrorDetails }

      # An added entry of `repositories` would raise read-only access that the Bundle grants, and the request leaves `read_only_repositories` out.
      variant :repository_read_only, -> { Anthropic::Beta::Organization::BetaRepositoryReadOnlyErrorDetails }

      # An added entry is a former name of a repository that is available to the organization.
      variant :repository_renamed, -> { Anthropic::Beta::Organization::BetaRepositoryRenamedErrorDetails }

      # An added entry of `read_only_repositories` names a repository that the Bundle grants write access to, and the request leaves `repositories` out.
      variant :repository_writable, -> { Anthropic::Beta::Organization::BetaRepositoryWritableErrorDetails }

      # The update lets the credential match a request that it did not match before, or changes a setting in `auth`, and leaves the secret out.
      variant :credential_auth_required, -> { Anthropic::BetaCredentialAuthRequiredErrorDetails }

      # The request includes a host that no credential may reach.
      variant :credential_host_not_allowed, -> { Anthropic::BetaCredentialHostNotAllowedErrorDetails }

      # The organization has a network rule that blocks requests to a host in the request or requires approval for them.
      variant :credential_host_restricted, -> { Anthropic::BetaCredentialHostRestrictedErrorDetails }

      # The Bundle holds as many credentials as it can. Only a create returns this.
      variant :credential_limit_exceeded, -> { Anthropic::BetaCredentialLimitExceededErrorDetails }

      # Another credential of the Bundle has the same `allowed_hosts` and `path_prefixes`.
      variant :credential_already_exists, -> { Anthropic::BetaCredentialAlreadyExistsErrorDetails }

      # `allowed_hosts` covers a host that a read-only credential of the Bundle also covers.
      variant :credential_host_in_use, -> { Anthropic::BetaCredentialHostInUseErrorDetails }

      # The credential is read-only: it is changed in claude.ai.
      variant :credential_read_only, -> { Anthropic::BetaCredentialReadOnlyErrorDetails }

      # Bundle Credentials are not enabled for the organization. An organization owner can delete the credential in claude.ai.
      variant :claude_tag_credentials_not_enabled,
              -> { Anthropic::Beta::Organization::BetaClaudeTagCredentialsNotEnabledErrorDetails }

      # The Bundle holds as many Bundle Domains as it can. Only a create returns this.
      variant :domain_limit_exceeded,
              -> { Anthropic::Beta::Organization::BetaDomainLimitExceededErrorDetails }

      # Another Bundle Domain of the Bundle has the same `match` and `action`.
      variant :domain_already_exists,
              -> { Anthropic::Beta::Organization::BetaDomainAlreadyExistsErrorDetails }

      # The Bundle Domain is read-only.
      variant :domain_read_only, -> { Anthropic::Beta::Organization::BetaDomainReadOnlyErrorDetails }

      module ErrorCode
        extend Anthropic::Internal::Type::Enum

        AVAILABLE_TOOLS_LIMIT_EXCEEDED = :available_tools_limit_exceeded
        CLAUDE_CODE_KEY_CREATOR_NOT_MEMBER = :claude_code_key_creator_not_member
        CLAUDE_CODE_VERSION_TOO_OLD = :claude_code_version_too_old
        CMEK_KEY_DISABLED = :cmek_key_disabled
        CMEK_KEY_NETWORK_BLOCKED = :cmek_key_network_blocked
        CMEK_NOT_APPROVED = :cmek_not_approved
        COMPACTION_BLOCK_AMBIGUOUS = :compaction_block_ambiguous
        COMPACTION_BLOCK_MISPLACED = :compaction_block_misplaced
        COMPACTION_CONTENT_MISMATCH = :compaction_content_mismatch
        COMPACTION_INCOMPLETE_TURN = :compaction_incomplete_turn
        COMPACTION_NOTHING_TO_SUMMARIZE = :compaction_nothing_to_summarize
        COMPACTION_SIGNATURE_INVALID = :compaction_signature_invalid
        COMPACTION_TOO_MANY_TOOL_REFERENCES = :compaction_too_many_tool_references
        COMPACTION_TOOL_CHANGES_MISMATCH = :compaction_tool_changes_mismatch
        IMAGE_DIMENSIONS_TOO_LARGE = :image_dimensions_too_large
        INFERENCE_GEO_REQUIRED = :inference_geo_required
        MEDIA_DOWNLOAD_FAILED = :media_download_failed
        MEDIA_PROCESSING_FAILED = :media_processing_failed
        ORGANIZATION_ON_HOLD = :organization_on_hold
        ORGANIZATION_URL_FETCH_DISABLED = :organization_url_fetch_disabled
        REQUEST_BODY_ENCODING_INVALID = :request_body_encoding_invalid
        REQUEST_BODY_ENCODING_UNSUPPORTED = :request_body_encoding_unsupported
        REQUEST_JSON_VALUES_LIMIT_EXCEEDED = :request_json_values_limit_exceeded
        THREAD_ALREADY_CONTINUED = :thread_already_continued
        THREAD_CONTINUE_IN_FLIGHT = :thread_continue_in_flight
        THREAD_FINGERPRINT_MISMATCH = :thread_fingerprint_mismatch
        THREAD_UNSUPPORTED_REQUEST = :thread_unsupported_request
        TOOL_NAME_CONFLICT = :tool_name_conflict
        TOOL_REFERENCE_UNRESOLVED = :tool_reference_unresolved
        USER_PROFILE_REQUIRED = :user_profile_required
        LINKED_ORGANIZATION_BILLING_UNAVAILABLE = :linked_organization_billing_unavailable
        LINKED_ORGANIZATION_SPEND_LIMIT_REACHED = :linked_organization_spend_limit_reached
        LINKED_BILLING_REQUIRED = :linked_billing_required
        ORGANIZATION_MEDIA_URLS_DISABLED = :organization_media_urls_disabled
        USER_PROFILE_BILLING_NOT_AUTHORIZED = :user_profile_billing_not_authorized
        USER_PROFILE_NOT_BILLABLE = :user_profile_not_billable
        THREAD_NOT_FOUND = :thread_not_found
        SKILL_READ_BLOCKED_UNDECRYPTABLE = :skill_read_blocked_undecryptable
        REQUEST_BODY_TOO_LARGE_AFTER_DECODING = :request_body_too_large_after_decoding
        CONTRACT_SPEND_LIMIT_REACHED = :contract_spend_limit_reached
        ENFORCED_SPEND_LIMIT_REACHED = :enforced_spend_limit_reached
        RAMP_LIMIT_EXCEEDED = :ramp_limit_exceeded
        SCHEMA_COMPILATION_RATE_LIMIT_EXCEEDED = :schema_compilation_rate_limit_exceeded
        CMEK_KEY_UNREACHABLE = :cmek_key_unreachable
        STORAGE_NOT_READY = :storage_not_ready
        COMPACTION_UNAVAILABLE = :compaction_unavailable
        DOCUMENT_TEXT_LIMIT_EXCEEDED = :document_text_limit_exceeded
        WORKSPACE_HUMAN_REVIEW_DISABLED = :workspace_human_review_disabled
        STORAGE_QUOTA_EXCEEDED = :storage_quota_exceeded
        FILE_NOT_DOWNLOADABLE = :file_not_downloadable
        FILE_EXPIRED = :file_expired
        CMEK_CONTEXT_UNAVAILABLE = :cmek_context_unavailable
        ORG_API_KEY_LIMIT_EXCEEDED = :org_api_key_limit_exceeded
        WORKSPACE_API_KEY_LIMIT_EXCEEDED = :workspace_api_key_limit_exceeded
        API_KEY_REQUESTER_UNCONFIRMED = :api_key_requester_unconfirmed
        SANDBOX_EGRESS_RESTRICTED = :sandbox_egress_restricted
        USER_PROFILE_NOT_FOUND = :user_profile_not_found
        EXTERNAL_KEY_IN_WORKSPACE_POLICY = :external_key_in_workspace_policy
        ALREADY_MEMBER = :already_member
        CANNOT_INVITE_EMAILS_WITH_UNVERIFIED_DOMAINS = :cannot_invite_emails_with_unverified_domains
        EMAIL_DOMAIN_NOT_ALLOWED = :email_domain_not_allowed
        INVITE_ALREADY_EXISTS = :invite_already_exists
        ORG_MEMBER_LIMIT_EXCEEDED = :org_member_limit_exceeded
        RBAC_GROUP_GRANTS_OWNER_ACCESS = :rbac_group_grants_owner_access
        RBAC_GROUP_OWNER_ACCESS_UNCONFIRMED = :rbac_group_owner_access_unconfirmed
        CANNOT_REMOVE_LAST_MEMBER = :cannot_remove_last_member
        CONCURRENT_MEMBERSHIP_CHANGE = :concurrent_membership_change
        EXTERNAL_KEY_VALIDATION_FAILED = :external_key_validation_failed
        EXTERNAL_KEY_VALIDATION_TIMED_OUT = :external_key_validation_timed_out
        KEY_PROFILE_MISMATCH = :key_profile_mismatch
        WORKSPACE_POLICY_VIOLATION = :workspace_policy_violation
        EXTERNAL_KEY_CHANGED = :external_key_changed
        WORKSPACE_CREATED_INCOMPLETE = :workspace_created_incomplete
        BAA_CONFIRMATION_REQUIRED = :baa_confirmation_required
        STORAGE_PROFILE_MISMATCH = :storage_profile_mismatch
        USER_PROFILE_CLEARED = :user_profile_cleared
        CHANGE_OUTCOME_UNKNOWN = :change_outcome_unknown
        STORAGE_ATTACHED_DURING_ARCHIVE = :storage_attached_during_archive
        WORKSPACE_MEMBER_LIMIT_EXCEEDED = :workspace_member_limit_exceeded
        COMPLIANCE_API_IN_USE = :compliance_api_in_use
        ORGANIZATION_TYPE_NOT_SUPPORTED = :organization_type_not_supported
        PARENT_ORGANIZATION_REQUIRED = :parent_organization_required
        RBAC_ROLE_NOT_FOUND = :rbac_role_not_found
        UNSUPPORTED_CHARSET = :unsupported_charset
        PLUGIN_NAME_TAKEN = :plugin_name_taken
        SKILL_NAME_TAKEN = :skill_name_taken
        REGISTRATION_PENDING = :registration_pending
        SCAN_FAILED = :scan_failed
        SCAN_PENDING = :scan_pending
        MCP_SERVER_NAME_INVALID = :mcp_server_name_invalid
        RESUMPTION_REQUEST_CHANGED = :resumption_request_changed
        RESUMPTION_TOKEN_INVALID = :resumption_token_invalid
        RESUMPTION_TOKEN_REQUIRED = :resumption_token_required
        RESUMPTION_TOKEN_UNUSABLE = :resumption_token_unusable
        ORGANIZATION_MCP_SERVERS_DISABLED = :organization_mcp_servers_disabled
        RESUMPTION_TOKEN_CHECK_UNAVAILABLE = :resumption_token_check_unavailable
        ENVIRONMENT_CREATE_DISABLED = :environment_create_disabled
        ENVIRONMENT_ARCHIVED = :environment_archived
        INVALID_CONFIG_TYPE_CHANGE = :invalid_config_type_change
        ENVIRONMENT_UPDATE_DISABLED = :environment_update_disabled
        HEARTBEAT_PRECONDITION_FAILED = :heartbeat_precondition_failed
        INVALID_METADATA = :invalid_metadata
        AUTHORIZATION_CHECK_UNAVAILABLE = :authorization_check_unavailable
        ELIGIBILITY_LIST_NOT_FOUND = :eligibility_list_not_found
        ELIGIBILITY_LIST_FILE_RETIRED = :eligibility_list_file_retired
        GRANT_REQUIRED = :grant_required
        ORGANIZATION_NOT_ELIGIBLE = :organization_not_eligible
        PROVIDER_NOT_ALLOWED = :provider_not_allowed
        UNSUPPORTED_REGION = :unsupported_region
        STORAGE_ALREADY_REGISTERED = :storage_already_registered
        INVALID_STORAGE_ARN = :invalid_storage_arn
        EXTERNAL_STORAGE_IN_USE = :external_storage_in_use
        EXTERNAL_STORAGE_IN_WORKSPACE_POLICY = :external_storage_in_workspace_policy
        STORAGE_VERIFICATION_FAILED = :storage_verification_failed
        EXTERNAL_KEY_NOT_FOUND = :external_key_not_found
        EXTERNAL_KEY_PROVIDER_MISMATCH = :external_key_provider_mismatch
        GCP_PROJECT_NOT_VERIFIED = :gcp_project_not_verified
        REGION_NOT_SUPPORTED = :region_not_supported
        STORAGE_NOT_APPROVED = :storage_not_approved
        GCP_PROJECT_CONTROLLED_BY_ANOTHER_ORGANIZATION = :gcp_project_controlled_by_another_organization
        STORAGE_IN_USE = :storage_in_use
        CANNOT_SIGN_OUT_PRIMARY_OWNER = :cannot_sign_out_primary_owner
        CANNOT_SIGN_OUT_SELF = :cannot_sign_out_self
        ORGANIZATION_NOT_ENROLLED_IN_BETA = :organization_not_enrolled_in_beta
        CANNOT_SIGN_OUT_MANAGED_MEMBER = :cannot_sign_out_managed_member
        CANNOT_SIGN_OUT_MEMBERSHIP_ADMIN = :cannot_sign_out_membership_admin
        CANNOT_SIGN_OUT_OWNER = :cannot_sign_out_owner
        CANNOT_SIGN_OUT_PRIVILEGED_MEMBER = :cannot_sign_out_privileged_member
        APPROVAL_REQUIRED = :approval_required
        EXTERNAL_STORAGE_NOT_AVAILABLE = :external_storage_not_available
        HUMAN_REVIEW_NOT_AVAILABLE = :human_review_not_available
        HUMAN_REVIEW_ON_WITH_EXTERNAL_STORAGE = :human_review_on_with_external_storage
        STORAGE_CAPACITY_REACHED = :storage_capacity_reached
        STORAGE_NOT_ATTACHABLE = :storage_not_attachable
        TRANSCRIPTS_STORAGE_REQUIRED = :transcripts_storage_required
        STORAGE_ATTACH_LIMIT_REACHED = :storage_attach_limit_reached
        STORAGE_PROFILE_STILL_REQUIRED = :storage_profile_still_required
        STORAGE_CHANGED_CONCURRENTLY = :storage_changed_concurrently
        WORKSPACE_CHANGED_CONCURRENTLY = :workspace_changed_concurrently
        IP_NOT_IN_ALLOWED_RANGE = :ip_not_in_allowed_range
        IP_ALLOWLIST_CANNOT_REMOVE_LAST_RANGE = :ip_allowlist_cannot_remove_last_range
        IP_ALLOWLIST_DUPLICATE_RANGE = :ip_allowlist_duplicate_range
        IP_ALLOWLIST_RANGE_TOO_BROAD = :ip_allowlist_range_too_broad
        IP_ALLOWLIST_TOO_MANY_CHANGES = :ip_allowlist_too_many_changes
        IP_ALLOWLIST_TOO_MANY_RANGES = :ip_allowlist_too_many_ranges
        IP_ALLOWLIST_WOULD_LOCK_OUT = :ip_allowlist_would_lock_out
        IP_ALLOWLIST_CHANGES_DISABLED = :ip_allowlist_changes_disabled
        IP_ALLOWLIST_BUSY = :ip_allowlist_busy
        IP_ALLOWLIST_VERSION_MISMATCH = :ip_allowlist_version_mismatch
        REPORT_PAGE_TOO_LARGE = :report_page_too_large
        TOO_MANY_REPORT_GROUPS = :too_many_report_groups
        SPEND_LIMITS_ADMIN_API_WRITES_NOT_ENABLED = :spend_limits_admin_api_writes_not_enabled
        TOO_MANY_CONNECTORS = :too_many_connectors
        TOO_MANY_CONNECTOR_REQUESTS = :too_many_connector_requests
        CONNECTOR_PREVIOUSLY_REMOVED = :connector_previously_removed
        CONNECTOR_REQUEST_DENIED = :connector_request_denied
        CONNECTOR_REQUIRES_SETUP = :connector_requires_setup
        CONNECTOR_UNAVAILABLE = :connector_unavailable
        LEGAL_ATTESTATION_REQUIRED = :legal_attestation_required
        BLOCK_NOT_REMOVED = :block_not_removed
        CONNECTOR_REQUEST_APPROVED = :connector_request_approved
        BLOCK_NOT_RECORDED = :block_not_recorded
        TAG_KEY_NOT_LIST = :tag_key_not_list
        INVALID_TAG_VALUE = :invalid_tag_value
        TAG_KEY_ARCHIVED = :tag_key_archived
        TOO_MANY_LISTED_TAG_VALUES = :too_many_listed_tag_values
        TAG_VALUE_ARCHIVED = :tag_value_archived
        TAG_VALUE_NOT_ON_LIST = :tag_value_not_on_list
        TOO_MANY_UNLISTED_TAG_VALUES = :too_many_unlisted_tag_values
        UNKNOWN_TAG_KEY = :unknown_tag_key
        REQUEST_BODY_TIMEOUT = :request_body_timeout
        SETTINGS_DOCUMENT_LIMIT_EXCEEDED = :settings_document_limit_exceeded
        SETTINGS_HISTORY_LIMIT_EXCEEDED = :settings_history_limit_exceeded
        CMEK_FEATURE_UNSUPPORTED = :cmek_feature_unsupported
        RBAC_GROUP_MANAGED_SETTINGS_NOT_FOUND = :rbac_group_managed_settings_not_found
        RBAC_GROUP_ORDER_LIMIT_EXCEEDED = :rbac_group_order_limit_exceeded
        RBAC_GROUP_NOT_FOUND = :rbac_group_not_found
        SLACK_CHANNEL_SET_UP_SETTINGS_REFUSED = :slack_channel_set_up_settings_refused
        API_KEY_SCOPE_MISSING = :api_key_scope_missing
        CLAUDE_TAG_WRITES_NOT_ENABLED = :claude_tag_writes_not_enabled
        COMPLIANCE_CONFIGURATION_RESTRICTED = :compliance_configuration_restricted
        ORGANIZATION_LEVEL_SCOPED_API_KEY_REQUIRED = :organization_level_scoped_api_key_required
        ENVIRONMENT_NOT_FOUND = :environment_not_found
        SLACK_CHANNEL_SET_UP_ENVIRONMENT_NOT_FOUND = :slack_channel_set_up_environment_not_found
        SLACK_CHANNEL_SET_UP_SETTINGS_CONFLICT = :slack_channel_set_up_settings_conflict
        BUNDLE_LIMIT_EXCEEDED = :bundle_limit_exceeded
        CMEK_NOT_RULED_OUT = :cmek_not_ruled_out
        CMEK_OPERATION_UNSUPPORTED = :cmek_operation_unsupported
        REMOTE_SESSIONS_NOT_ENABLED = :remote_sessions_not_enabled
        BUNDLE_ATTACHMENT_NOT_SUPPORTED = :bundle_attachment_not_supported
        BUNDLE_ON_CALL = :bundle_on_call
        PLUGIN_LIMIT_EXCEEDED = :plugin_limit_exceeded
        PLUGIN_NOT_AVAILABLE = :plugin_not_available
        REPOSITORY_LIMIT_EXCEEDED = :repository_limit_exceeded
        REPOSITORY_NOT_AVAILABLE = :repository_not_available
        REPOSITORY_READ_ONLY = :repository_read_only
        REPOSITORY_RENAMED = :repository_renamed
        REPOSITORY_WRITABLE = :repository_writable
        CREDENTIAL_AUTH_REQUIRED = :credential_auth_required
        CREDENTIAL_HOST_NOT_ALLOWED = :credential_host_not_allowed
        CREDENTIAL_HOST_RESTRICTED = :credential_host_restricted
        CREDENTIAL_LIMIT_EXCEEDED = :credential_limit_exceeded
        CREDENTIAL_ALREADY_EXISTS = :credential_already_exists
        CREDENTIAL_HOST_IN_USE = :credential_host_in_use
        CREDENTIAL_READ_ONLY = :credential_read_only
        CLAUDE_TAG_CREDENTIALS_NOT_ENABLED = :claude_tag_credentials_not_enabled
        DOMAIN_LIMIT_EXCEEDED = :domain_limit_exceeded
        DOMAIN_ALREADY_EXISTS = :domain_already_exists
        DOMAIN_READ_ONLY = :domain_read_only

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @!method self.variants
      #   @return [Array(Anthropic::Models::AvailableToolsLimitExceededErrorDetails, Anthropic::Models::ClaudeCodeKeyCreatorNotMemberErrorDetails, Anthropic::Models::ClaudeCodeVersionTooOldErrorDetails, Anthropic::Models::CMEKKeyDisabledErrorDetails, Anthropic::Models::CMEKKeyNetworkBlockedErrorDetails, Anthropic::Models::CMEKNotApprovedErrorDetails, Anthropic::Models::CompactionBlockAmbiguousErrorDetails, Anthropic::Models::CompactionBlockMisplacedErrorDetails, Anthropic::Models::CompactionContentMismatchErrorDetails, Anthropic::Models::CompactionIncompleteTurnErrorDetails, Anthropic::Models::CompactionNothingToSummarizeErrorDetails, Anthropic::Models::CompactionSignatureInvalidErrorDetails, Anthropic::Models::CompactionTooManyToolReferencesErrorDetails, Anthropic::Models::CompactionToolChangesMismatchErrorDetails, Anthropic::Models::ImageDimensionsTooLargeErrorDetails, Anthropic::Models::InferenceGeoRequiredErrorDetails, Anthropic::Models::MediaDownloadFailedErrorDetails, Anthropic::Models::MediaProcessingFailedErrorDetails, Anthropic::Models::OrganizationOnHoldErrorDetails, Anthropic::Models::OrganizationURLFetchDisabledErrorDetails, Anthropic::Models::RequestBodyEncodingInvalidErrorDetails, Anthropic::Models::RequestBodyEncodingUnsupportedErrorDetails, Anthropic::Models::RequestJSONValuesLimitExceededErrorDetails, Anthropic::Models::ThreadAlreadyContinuedErrorDetails, Anthropic::Models::ThreadContinueInFlightErrorDetails, Anthropic::Models::ThreadFingerprintMismatchErrorDetails, Anthropic::Models::ThreadUnsupportedRequestErrorDetails, Anthropic::Models::ToolNameConflictErrorDetails, Anthropic::Models::ToolReferenceUnresolvedErrorDetails, Anthropic::Models::UserProfileRequiredErrorDetails, Anthropic::Models::LinkedOrganizationBillingUnavailableErrorDetails, Anthropic::Models::LinkedOrganizationSpendLimitReachedErrorDetails, Anthropic::Models::LinkedBillingRequiredErrorDetails, Anthropic::Models::OrganizationMediaURLsDisabledErrorDetails, Anthropic::Models::UserProfileBillingNotAuthorizedErrorDetails, Anthropic::Models::UserProfileNotBillableErrorDetails, Anthropic::Models::ThreadNotFoundErrorDetails, Anthropic::Models::SkillReadBlockedUndecryptableErrorDetails, Anthropic::Models::RequestBodyTooLargeAfterDecodingErrorDetails, Anthropic::Models::ContractSpendLimitReachedErrorDetails, Anthropic::Models::EnforcedSpendLimitReachedErrorDetails, Anthropic::Models::RampLimitExceededErrorDetails, Anthropic::Models::SchemaCompilationRateLimitExceededErrorDetails, Anthropic::Models::CMEKKeyUnreachableErrorDetails, Anthropic::Models::StorageNotReadyErrorDetails, Anthropic::Models::CompactionUnavailableErrorDetails, Anthropic::Models::DocumentTextLimitExceededErrorDetails, Anthropic::Models::WorkspaceHumanReviewDisabledErrorDetails, Anthropic::Models::StorageQuotaExceededErrorDetails, Anthropic::Models::FileNotDownloadableErrorDetails, Anthropic::Models::FileExpiredErrorDetails, Anthropic::Models::CMEKContextUnavailableErrorDetails, Anthropic::Models::Organization::OrgAPIKeyLimitExceededErrorDetails, Anthropic::Models::Organization::WorkspaceAPIKeyLimitExceededErrorDetails, Anthropic::Models::APIKeyRequesterUnconfirmedErrorDetails, Anthropic::Models::SandboxEgressRestrictedErrorDetails, Anthropic::Models::UserProfileNotFoundErrorDetails, Anthropic::Models::Organization::ExternalKeyInWorkspacePolicyErrorDetails, Anthropic::Models::Organization::AlreadyMemberErrorDetails, Anthropic::Models::Organization::CannotInviteEmailsWithUnverifiedDomainsErrorDetails, Anthropic::Models::Organization::EmailDomainNotAllowedErrorDetails, Anthropic::Models::Organization::InviteAlreadyExistsErrorDetails, Anthropic::Models::OrgMemberLimitExceededErrorDetails, Anthropic::Models::Organization::RBACGroupGrantsOwnerAccessErrorDetails, Anthropic::Models::Organization::RBACGroupOwnerAccessUnconfirmedErrorDetails, Anthropic::Models::Organization::CannotRemoveLastMemberErrorDetails, Anthropic::Models::ConcurrentMembershipChangeErrorDetails, Anthropic::Models::Organization::ExternalKeyValidationFailedErrorDetails, Anthropic::Models::Organization::ExternalKeyValidationTimedOutErrorDetails, Anthropic::Models::Organization::KeyProfileMismatchErrorDetails, Anthropic::Models::Organization::WorkspacePolicyViolationErrorDetails, Anthropic::Models::Organization::ExternalKeyChangedErrorDetails, Anthropic::Models::Organization::WorkspaceCreatedIncompleteErrorDetails, Anthropic::Models::Organization::BAAConfirmationRequiredErrorDetails, Anthropic::Models::Organization::StorageProfileMismatchErrorDetails, Anthropic::Models::Organization::UserProfileClearedErrorDetails, Anthropic::Models::ChangeOutcomeUnknownErrorDetails, Anthropic::Models::Organization::StorageAttachedDuringArchiveErrorDetails, Anthropic::Models::Organization::WorkspaceMemberLimitExceededErrorDetails, Anthropic::Models::Organization::ComplianceAPIInUseErrorDetails, Anthropic::Models::OrganizationTypeNotSupportedErrorDetails, Anthropic::Models::ParentOrganizationRequiredErrorDetails, Anthropic::Models::RBACRoleNotFoundErrorDetails, Anthropic::Models::UnsupportedCharsetErrorDetails, Anthropic::Models::Organization::PluginNameTakenErrorDetails, Anthropic::Models::SkillNameTakenErrorDetails, Anthropic::Models::Organization::RegistrationPendingErrorDetails, Anthropic::Models::Organization::ScanFailedErrorDetails, Anthropic::Models::Organization::ScanPendingErrorDetails, Anthropic::Models::BetaMCPServerNameInvalidErrorDetails, Anthropic::Models::Beta::BetaResumptionRequestChangedErrorDetails, Anthropic::Models::Beta::BetaResumptionTokenInvalidErrorDetails, Anthropic::Models::Beta::BetaResumptionTokenRequiredErrorDetails, Anthropic::Models::Beta::BetaResumptionTokenUnusableErrorDetails, Anthropic::Models::BetaOrganizationMCPServersDisabledErrorDetails, Anthropic::Models::Beta::BetaResumptionTokenCheckUnavailableErrorDetails, Anthropic::Models::Beta::BetaEnvironmentCreateDisabledErrorDetails, Anthropic::Models::Beta::BetaEnvironmentArchivedErrorDetails, Anthropic::Models::Beta::BetaInvalidConfigTypeChangeErrorDetails, Anthropic::Models::Beta::BetaEnvironmentUpdateDisabledErrorDetails, Anthropic::Models::Beta::Environments::BetaHeartbeatPreconditionFailedErrorDetails, Anthropic::Models::Beta::BetaInvalidMetadataErrorDetails, Anthropic::Models::Beta::BetaAuthorizationCheckUnavailableErrorDetails, Anthropic::Models::Beta::UserProfiles::BetaEligibilityListNotFoundErrorDetails, Anthropic::Models::Beta::UserProfiles::BetaEligibilityListFileRetiredErrorDetails, Anthropic::Models::Beta::Organization::BetaGrantRequiredErrorDetails, Anthropic::Models::Beta::BetaOrganizationNotEligibleErrorDetails, Anthropic::Models::Beta::Organization::BetaProviderNotAllowedErrorDetails, Anthropic::Models::Beta::Organization::BetaUnsupportedRegionErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageAlreadyRegisteredErrorDetails, Anthropic::Models::Beta::Organization::BetaInvalidStorageARNErrorDetails, Anthropic::Models::Beta::Organization::BetaExternalStorageInUseErrorDetails, Anthropic::Models::Beta::Organization::BetaExternalStorageInWorkspacePolicyErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageVerificationFailedErrorDetails, Anthropic::Models::BetaExternalKeyNotFoundErrorDetails, Anthropic::Models::BetaExternalKeyProviderMismatchErrorDetails, Anthropic::Models::BetaGCPProjectNotVerifiedErrorDetails, Anthropic::Models::BetaRegionNotSupportedErrorDetails, Anthropic::Models::BetaStorageNotApprovedErrorDetails, Anthropic::Models::BetaGCPProjectControlledByAnotherOrganizationErrorDetails, Anthropic::Models::BetaStorageInUseErrorDetails, Anthropic::Models::Beta::Organization::BetaCannotSignOutPrimaryOwnerErrorDetails, Anthropic::Models::Beta::Organization::BetaCannotSignOutSelfErrorDetails, Anthropic::Models::BetaOrganizationNotEnrolledInBetaErrorDetails, Anthropic::Models::Beta::Organization::BetaCannotSignOutManagedMemberErrorDetails, Anthropic::Models::Beta::Organization::BetaCannotSignOutMembershipAdminErrorDetails, Anthropic::Models::Beta::Organization::BetaCannotSignOutOwnerErrorDetails, Anthropic::Models::Beta::Organization::BetaCannotSignOutPrivilegedMemberErrorDetails, Anthropic::Models::Beta::BetaApprovalRequiredErrorDetails, Anthropic::Models::Beta::Organization::BetaExternalStorageNotAvailableErrorDetails, Anthropic::Models::Beta::BetaHumanReviewNotAvailableErrorDetails, Anthropic::Models::Beta::Organization::BetaHumanReviewOnWithExternalStorageErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageCapacityReachedErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageNotAttachableErrorDetails, Anthropic::Models::Beta::Organization::BetaTranscriptsStorageRequiredErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageAttachLimitReachedErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageProfileStillRequiredErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageChangedConcurrentlyErrorDetails, Anthropic::Models::Beta::Organization::BetaWorkspaceChangedConcurrentlyErrorDetails, Anthropic::Models::BetaIPNotInAllowedRangeErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistCannotRemoveLastRangeErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistDuplicateRangeErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistRangeTooBroadErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistTooManyChangesErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistTooManyRangesErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistWouldLockOutErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistChangesDisabledErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistBusyErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistVersionMismatchErrorDetails, Anthropic::Models::Beta::BetaReportPageTooLargeErrorDetails, Anthropic::Models::Beta::BetaTooManyReportGroupsErrorDetails, Anthropic::Models::Beta::Organization::BetaSpendLimitsAdminAPIWritesNotEnabledErrorDetails, Anthropic::Models::Beta::Organization::BetaTooManyConnectorsErrorDetails, Anthropic::Models::Beta::Organization::BetaTooManyConnectorRequestsErrorDetails, Anthropic::Models::Beta::Organization::BetaConnectorPreviouslyRemovedErrorDetails, Anthropic::Models::Beta::Organization::BetaConnectorRequestDeniedErrorDetails, Anthropic::Models::Beta::Organization::BetaConnectorRequiresSetupErrorDetails, Anthropic::Models::Beta::Organization::BetaConnectorUnavailableErrorDetails, Anthropic::Models::Beta::BetaLegalAttestationRequiredErrorDetails, Anthropic::Models::Beta::Organization::BetaBlockNotRemovedErrorDetails, Anthropic::Models::Beta::Organization::BetaConnectorRequestApprovedErrorDetails, Anthropic::Models::Beta::Organization::BetaBlockNotRecordedErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaTagKeyNotListErrorDetails, Anthropic::Models::Beta::BetaInvalidTagValueErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaTagKeyArchivedErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaTooManyListedTagValuesErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaTagValueArchivedErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaTagValueNotOnListErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaTooManyUnlistedTagValuesErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaUnknownTagKeyErrorDetails, Anthropic::Models::BetaRequestBodyTimeoutErrorDetails, Anthropic::Models::Beta::Organization::ClaudeCode::BetaSettingsDocumentLimitExceededErrorDetails, Anthropic::Models::Beta::Organization::ClaudeCode::BetaSettingsHistoryLimitExceededErrorDetails, Anthropic::Models::Beta::Organization::ClaudeCode::BetaCMEKFeatureUnsupportedErrorDetails, Anthropic::Models::Beta::Organization::ClaudeCode::BetaRBACGroupManagedSettingsNotFoundErrorDetails, Anthropic::Models::Beta::Organization::ClaudeCode::BetaRBACGroupOrderLimitExceededErrorDetails, Anthropic::Models::Beta::Organization::BetaRBACGroupNotFoundErrorDetails, Anthropic::Models::Beta::Organization::BetaSlackChannelSetUpSettingsRefusedErrorDetails, Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingErrorDetails, Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledErrorDetails, Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedErrorDetails, Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredErrorDetails, Anthropic::Models::Beta::BetaEnvironmentNotFoundErrorDetails, Anthropic::Models::Beta::Organization::BetaSlackChannelSetUpEnvironmentNotFoundErrorDetails, Anthropic::Models::Beta::Organization::BetaSlackChannelSetUpSettingsConflictErrorDetails, Anthropic::Models::Beta::Organization::BetaBundleLimitExceededErrorDetails, Anthropic::Models::BetaCMEKNotRuledOutErrorDetails, Anthropic::Models::BetaCMEKOperationUnsupportedErrorDetails, Anthropic::Models::BetaRemoteSessionsNotEnabledErrorDetails, Anthropic::Models::Beta::Organization::BetaBundleAttachmentNotSupportedErrorDetails, Anthropic::Models::Beta::Organization::BetaBundleOnCallErrorDetails, Anthropic::Models::Beta::Organization::BetaPluginLimitExceededErrorDetails, Anthropic::Models::Beta::Organization::BetaPluginNotAvailableErrorDetails, Anthropic::Models::Beta::Organization::BetaRepositoryLimitExceededErrorDetails, Anthropic::Models::Beta::Organization::BetaRepositoryNotAvailableErrorDetails, Anthropic::Models::Beta::Organization::BetaRepositoryReadOnlyErrorDetails, Anthropic::Models::Beta::Organization::BetaRepositoryRenamedErrorDetails, Anthropic::Models::Beta::Organization::BetaRepositoryWritableErrorDetails, Anthropic::Models::BetaCredentialAuthRequiredErrorDetails, Anthropic::Models::BetaCredentialHostNotAllowedErrorDetails, Anthropic::Models::BetaCredentialHostRestrictedErrorDetails, Anthropic::Models::BetaCredentialLimitExceededErrorDetails, Anthropic::Models::BetaCredentialAlreadyExistsErrorDetails, Anthropic::Models::BetaCredentialHostInUseErrorDetails, Anthropic::Models::BetaCredentialReadOnlyErrorDetails, Anthropic::Models::Beta::Organization::BetaClaudeTagCredentialsNotEnabledErrorDetails, Anthropic::Models::Beta::Organization::BetaDomainLimitExceededErrorDetails, Anthropic::Models::Beta::Organization::BetaDomainAlreadyExistsErrorDetails, Anthropic::Models::Beta::Organization::BetaDomainReadOnlyErrorDetails)]

      # Creates a new instance of the variant class whose `error_code` matches the given
      # value, passing the remaining arguments to its constructor.
      #
      # Some parameter documentations has been truncated, see
      # {Anthropic::Models::ErrorDetails} for more details.
      #
      # @param error_code [Symbol, Anthropic::Models::ErrorDetails::ErrorCode, String]
      #
      # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
      #
      #   @option args [Integer] :max_side_length_pixels The limit the images exceeded: the largest width or height, in pixels, that an…
      #
      #   @option args [Array<String>] :paths The position of every image over the limit, in the order you sent them, nested…
      #
      #   @option args [String, nil] :appeal_url
      #
      #   @option args [Array<Symbol, Anthropic::Models::ThreadUnsupportedFeatureName>, nil] :unsupported Each entry names a request field or an organization setting that Threads do not…
      #
      #   @option args [Symbol, Anthropic::Models::Organization::WorkspacePolicyField, String, String, nil, Symbol, Anthropic::Models::Beta::Organization::BetaWorkspaceChangedConcurrentlyField] :field The request field the broken rule applies to. Other values may be returned.
      #
      #   @option args [String] :workspace_id ID of the Workspace the request created.
      #
      #   @option args [String, nil, String] :plugin_id
      #
      #   @option args [String] :skill_name
      #
      #   @option args [String] :plugin_version_id
      #
      #   @option args [Anthropic::Models::Beta::Environments::BetaWorkLeaseState] :current_state The lease as the server holds it.
      #
      #   @option args [Array<Anthropic::Models::Beta::Organization::BetaExternalStorageFailedCheck>] :failed_checks One entry for each check that failed.
      #
      #   @option args [String] :ip_range The network, normalized.
      #
      #   @option args [Integer] :min_prefix_length The shortest prefix accepted for the range's IP version.
      #
      #   @option args [Integer] :added The number of ranges the request adds.
      #
      #   @option args [Integer] :max_changes The most changes one request can make.
      #
      #   @option args [Integer] :removed The number of ranges the request removes.
      #
      #   @option args [Integer] :max_ranges The most ranges the list can hold.
      #
      #   @option args [String] :current_ip The address the request came from.
      #
      #   @option args [Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequiresSetupErrorDetails::Setup] :setup The input the connector needs: `url_choice`, a choice of URL…
      #
      #   @option args [String] :slack_channel_id The identifier of the channel the request set up, starting with `slch_`.
      #
      #   @option args [Array<String>] :plugin_ids Each identifier of the request that names no Plugin available to the…
      #
      #   @option args [Array<String>] :repositories Each such entry as sent, in the order sent.
      #
      #   @option args [Hash{Symbol=>String}] :current_names Each such entry as sent, mapped to the repository's current entry.
      #
      #   @option args [String] :credential_id That credential's identifier, starting with `apc_`.
      #
      #   @option args [String] :domain_id That Bundle Domain's identifier, starting with `apr_`.
      #
      # @raise [ArgumentError]
      # @return [Anthropic::Models::AvailableToolsLimitExceededErrorDetails, Anthropic::Models::ClaudeCodeKeyCreatorNotMemberErrorDetails, Anthropic::Models::ClaudeCodeVersionTooOldErrorDetails, Anthropic::Models::CMEKKeyDisabledErrorDetails, Anthropic::Models::CMEKKeyNetworkBlockedErrorDetails, Anthropic::Models::CMEKNotApprovedErrorDetails, Anthropic::Models::CompactionBlockAmbiguousErrorDetails, Anthropic::Models::CompactionBlockMisplacedErrorDetails, Anthropic::Models::CompactionContentMismatchErrorDetails, Anthropic::Models::CompactionIncompleteTurnErrorDetails, Anthropic::Models::CompactionNothingToSummarizeErrorDetails, Anthropic::Models::CompactionSignatureInvalidErrorDetails, Anthropic::Models::CompactionTooManyToolReferencesErrorDetails, Anthropic::Models::CompactionToolChangesMismatchErrorDetails, Anthropic::Models::ImageDimensionsTooLargeErrorDetails, Anthropic::Models::InferenceGeoRequiredErrorDetails, Anthropic::Models::MediaDownloadFailedErrorDetails, Anthropic::Models::MediaProcessingFailedErrorDetails, Anthropic::Models::OrganizationOnHoldErrorDetails, Anthropic::Models::OrganizationURLFetchDisabledErrorDetails, Anthropic::Models::RequestBodyEncodingInvalidErrorDetails, Anthropic::Models::RequestBodyEncodingUnsupportedErrorDetails, Anthropic::Models::RequestJSONValuesLimitExceededErrorDetails, Anthropic::Models::ThreadAlreadyContinuedErrorDetails, Anthropic::Models::ThreadContinueInFlightErrorDetails, Anthropic::Models::ThreadFingerprintMismatchErrorDetails, Anthropic::Models::ThreadUnsupportedRequestErrorDetails, Anthropic::Models::ToolNameConflictErrorDetails, Anthropic::Models::ToolReferenceUnresolvedErrorDetails, Anthropic::Models::UserProfileRequiredErrorDetails, Anthropic::Models::LinkedOrganizationBillingUnavailableErrorDetails, Anthropic::Models::LinkedOrganizationSpendLimitReachedErrorDetails, Anthropic::Models::LinkedBillingRequiredErrorDetails, Anthropic::Models::OrganizationMediaURLsDisabledErrorDetails, Anthropic::Models::UserProfileBillingNotAuthorizedErrorDetails, Anthropic::Models::UserProfileNotBillableErrorDetails, Anthropic::Models::ThreadNotFoundErrorDetails, Anthropic::Models::SkillReadBlockedUndecryptableErrorDetails, Anthropic::Models::RequestBodyTooLargeAfterDecodingErrorDetails, Anthropic::Models::ContractSpendLimitReachedErrorDetails, Anthropic::Models::EnforcedSpendLimitReachedErrorDetails, Anthropic::Models::RampLimitExceededErrorDetails, Anthropic::Models::SchemaCompilationRateLimitExceededErrorDetails, Anthropic::Models::CMEKKeyUnreachableErrorDetails, Anthropic::Models::StorageNotReadyErrorDetails, Anthropic::Models::CompactionUnavailableErrorDetails, Anthropic::Models::DocumentTextLimitExceededErrorDetails, Anthropic::Models::WorkspaceHumanReviewDisabledErrorDetails, Anthropic::Models::StorageQuotaExceededErrorDetails, Anthropic::Models::FileNotDownloadableErrorDetails, Anthropic::Models::FileExpiredErrorDetails, Anthropic::Models::CMEKContextUnavailableErrorDetails, Anthropic::Models::Organization::OrgAPIKeyLimitExceededErrorDetails, Anthropic::Models::Organization::WorkspaceAPIKeyLimitExceededErrorDetails, Anthropic::Models::APIKeyRequesterUnconfirmedErrorDetails, Anthropic::Models::SandboxEgressRestrictedErrorDetails, Anthropic::Models::UserProfileNotFoundErrorDetails, Anthropic::Models::Organization::ExternalKeyInWorkspacePolicyErrorDetails, Anthropic::Models::Organization::AlreadyMemberErrorDetails, Anthropic::Models::Organization::CannotInviteEmailsWithUnverifiedDomainsErrorDetails, Anthropic::Models::Organization::EmailDomainNotAllowedErrorDetails, Anthropic::Models::Organization::InviteAlreadyExistsErrorDetails, Anthropic::Models::OrgMemberLimitExceededErrorDetails, Anthropic::Models::Organization::RBACGroupGrantsOwnerAccessErrorDetails, Anthropic::Models::Organization::RBACGroupOwnerAccessUnconfirmedErrorDetails, Anthropic::Models::Organization::CannotRemoveLastMemberErrorDetails, Anthropic::Models::ConcurrentMembershipChangeErrorDetails, Anthropic::Models::Organization::ExternalKeyValidationFailedErrorDetails, Anthropic::Models::Organization::ExternalKeyValidationTimedOutErrorDetails, Anthropic::Models::Organization::KeyProfileMismatchErrorDetails, Anthropic::Models::Organization::WorkspacePolicyViolationErrorDetails, Anthropic::Models::Organization::ExternalKeyChangedErrorDetails, Anthropic::Models::Organization::WorkspaceCreatedIncompleteErrorDetails, Anthropic::Models::Organization::BAAConfirmationRequiredErrorDetails, Anthropic::Models::Organization::StorageProfileMismatchErrorDetails, Anthropic::Models::Organization::UserProfileClearedErrorDetails, Anthropic::Models::ChangeOutcomeUnknownErrorDetails, Anthropic::Models::Organization::StorageAttachedDuringArchiveErrorDetails, Anthropic::Models::Organization::WorkspaceMemberLimitExceededErrorDetails, Anthropic::Models::Organization::ComplianceAPIInUseErrorDetails, Anthropic::Models::OrganizationTypeNotSupportedErrorDetails, Anthropic::Models::ParentOrganizationRequiredErrorDetails, Anthropic::Models::RBACRoleNotFoundErrorDetails, Anthropic::Models::UnsupportedCharsetErrorDetails, Anthropic::Models::Organization::PluginNameTakenErrorDetails, Anthropic::Models::SkillNameTakenErrorDetails, Anthropic::Models::Organization::RegistrationPendingErrorDetails, Anthropic::Models::Organization::ScanFailedErrorDetails, Anthropic::Models::Organization::ScanPendingErrorDetails, Anthropic::Models::BetaMCPServerNameInvalidErrorDetails, Anthropic::Models::Beta::BetaResumptionRequestChangedErrorDetails, Anthropic::Models::Beta::BetaResumptionTokenInvalidErrorDetails, Anthropic::Models::Beta::BetaResumptionTokenRequiredErrorDetails, Anthropic::Models::Beta::BetaResumptionTokenUnusableErrorDetails, Anthropic::Models::BetaOrganizationMCPServersDisabledErrorDetails, Anthropic::Models::Beta::BetaResumptionTokenCheckUnavailableErrorDetails, Anthropic::Models::Beta::BetaEnvironmentCreateDisabledErrorDetails, Anthropic::Models::Beta::BetaEnvironmentArchivedErrorDetails, Anthropic::Models::Beta::BetaInvalidConfigTypeChangeErrorDetails, Anthropic::Models::Beta::BetaEnvironmentUpdateDisabledErrorDetails, Anthropic::Models::Beta::Environments::BetaHeartbeatPreconditionFailedErrorDetails, Anthropic::Models::Beta::BetaInvalidMetadataErrorDetails, Anthropic::Models::Beta::BetaAuthorizationCheckUnavailableErrorDetails, Anthropic::Models::Beta::UserProfiles::BetaEligibilityListNotFoundErrorDetails, Anthropic::Models::Beta::UserProfiles::BetaEligibilityListFileRetiredErrorDetails, Anthropic::Models::Beta::Organization::BetaGrantRequiredErrorDetails, Anthropic::Models::Beta::BetaOrganizationNotEligibleErrorDetails, Anthropic::Models::Beta::Organization::BetaProviderNotAllowedErrorDetails, Anthropic::Models::Beta::Organization::BetaUnsupportedRegionErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageAlreadyRegisteredErrorDetails, Anthropic::Models::Beta::Organization::BetaInvalidStorageARNErrorDetails, Anthropic::Models::Beta::Organization::BetaExternalStorageInUseErrorDetails, Anthropic::Models::Beta::Organization::BetaExternalStorageInWorkspacePolicyErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageVerificationFailedErrorDetails, Anthropic::Models::BetaExternalKeyNotFoundErrorDetails, Anthropic::Models::BetaExternalKeyProviderMismatchErrorDetails, Anthropic::Models::BetaGCPProjectNotVerifiedErrorDetails, Anthropic::Models::BetaRegionNotSupportedErrorDetails, Anthropic::Models::BetaStorageNotApprovedErrorDetails, Anthropic::Models::BetaGCPProjectControlledByAnotherOrganizationErrorDetails, Anthropic::Models::BetaStorageInUseErrorDetails, Anthropic::Models::Beta::Organization::BetaCannotSignOutPrimaryOwnerErrorDetails, Anthropic::Models::Beta::Organization::BetaCannotSignOutSelfErrorDetails, Anthropic::Models::BetaOrganizationNotEnrolledInBetaErrorDetails, Anthropic::Models::Beta::Organization::BetaCannotSignOutManagedMemberErrorDetails, Anthropic::Models::Beta::Organization::BetaCannotSignOutMembershipAdminErrorDetails, Anthropic::Models::Beta::Organization::BetaCannotSignOutOwnerErrorDetails, Anthropic::Models::Beta::Organization::BetaCannotSignOutPrivilegedMemberErrorDetails, Anthropic::Models::Beta::BetaApprovalRequiredErrorDetails, Anthropic::Models::Beta::Organization::BetaExternalStorageNotAvailableErrorDetails, Anthropic::Models::Beta::BetaHumanReviewNotAvailableErrorDetails, Anthropic::Models::Beta::Organization::BetaHumanReviewOnWithExternalStorageErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageCapacityReachedErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageNotAttachableErrorDetails, Anthropic::Models::Beta::Organization::BetaTranscriptsStorageRequiredErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageAttachLimitReachedErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageProfileStillRequiredErrorDetails, Anthropic::Models::Beta::Organization::BetaStorageChangedConcurrentlyErrorDetails, Anthropic::Models::Beta::Organization::BetaWorkspaceChangedConcurrentlyErrorDetails, Anthropic::Models::BetaIPNotInAllowedRangeErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistCannotRemoveLastRangeErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistDuplicateRangeErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistRangeTooBroadErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistTooManyChangesErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistTooManyRangesErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistWouldLockOutErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistChangesDisabledErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistBusyErrorDetails, Anthropic::Models::Beta::Organization::BetaIPAllowlistVersionMismatchErrorDetails, Anthropic::Models::Beta::BetaReportPageTooLargeErrorDetails, Anthropic::Models::Beta::BetaTooManyReportGroupsErrorDetails, Anthropic::Models::Beta::Organization::BetaSpendLimitsAdminAPIWritesNotEnabledErrorDetails, Anthropic::Models::Beta::Organization::BetaTooManyConnectorsErrorDetails, Anthropic::Models::Beta::Organization::BetaTooManyConnectorRequestsErrorDetails, Anthropic::Models::Beta::Organization::BetaConnectorPreviouslyRemovedErrorDetails, Anthropic::Models::Beta::Organization::BetaConnectorRequestDeniedErrorDetails, Anthropic::Models::Beta::Organization::BetaConnectorRequiresSetupErrorDetails, Anthropic::Models::Beta::Organization::BetaConnectorUnavailableErrorDetails, Anthropic::Models::Beta::BetaLegalAttestationRequiredErrorDetails, Anthropic::Models::Beta::Organization::BetaBlockNotRemovedErrorDetails, Anthropic::Models::Beta::Organization::BetaConnectorRequestApprovedErrorDetails, Anthropic::Models::Beta::Organization::BetaBlockNotRecordedErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaTagKeyNotListErrorDetails, Anthropic::Models::Beta::BetaInvalidTagValueErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaTagKeyArchivedErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaTooManyListedTagValuesErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaTagValueArchivedErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaTagValueNotOnListErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaTooManyUnlistedTagValuesErrorDetails, Anthropic::Models::Beta::Organization::Apps::BetaUnknownTagKeyErrorDetails, Anthropic::Models::BetaRequestBodyTimeoutErrorDetails, Anthropic::Models::Beta::Organization::ClaudeCode::BetaSettingsDocumentLimitExceededErrorDetails, Anthropic::Models::Beta::Organization::ClaudeCode::BetaSettingsHistoryLimitExceededErrorDetails, Anthropic::Models::Beta::Organization::ClaudeCode::BetaCMEKFeatureUnsupportedErrorDetails, Anthropic::Models::Beta::Organization::ClaudeCode::BetaRBACGroupManagedSettingsNotFoundErrorDetails, Anthropic::Models::Beta::Organization::ClaudeCode::BetaRBACGroupOrderLimitExceededErrorDetails, Anthropic::Models::Beta::Organization::BetaRBACGroupNotFoundErrorDetails, Anthropic::Models::Beta::Organization::BetaSlackChannelSetUpSettingsRefusedErrorDetails, Anthropic::Models::Beta::Organization::BetaAPIKeyScopeMissingErrorDetails, Anthropic::Models::Beta::Organization::BetaClaudeTagWritesNotEnabledErrorDetails, Anthropic::Models::Beta::Organization::BetaComplianceConfigurationRestrictedErrorDetails, Anthropic::Models::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredErrorDetails, Anthropic::Models::Beta::BetaEnvironmentNotFoundErrorDetails, Anthropic::Models::Beta::Organization::BetaSlackChannelSetUpEnvironmentNotFoundErrorDetails, Anthropic::Models::Beta::Organization::BetaSlackChannelSetUpSettingsConflictErrorDetails, Anthropic::Models::Beta::Organization::BetaBundleLimitExceededErrorDetails, Anthropic::Models::BetaCMEKNotRuledOutErrorDetails, Anthropic::Models::BetaCMEKOperationUnsupportedErrorDetails, Anthropic::Models::BetaRemoteSessionsNotEnabledErrorDetails, Anthropic::Models::Beta::Organization::BetaBundleAttachmentNotSupportedErrorDetails, Anthropic::Models::Beta::Organization::BetaBundleOnCallErrorDetails, Anthropic::Models::Beta::Organization::BetaPluginLimitExceededErrorDetails, Anthropic::Models::Beta::Organization::BetaPluginNotAvailableErrorDetails, Anthropic::Models::Beta::Organization::BetaRepositoryLimitExceededErrorDetails, Anthropic::Models::Beta::Organization::BetaRepositoryNotAvailableErrorDetails, Anthropic::Models::Beta::Organization::BetaRepositoryReadOnlyErrorDetails, Anthropic::Models::Beta::Organization::BetaRepositoryRenamedErrorDetails, Anthropic::Models::Beta::Organization::BetaRepositoryWritableErrorDetails, Anthropic::Models::BetaCredentialAuthRequiredErrorDetails, Anthropic::Models::BetaCredentialHostNotAllowedErrorDetails, Anthropic::Models::BetaCredentialHostRestrictedErrorDetails, Anthropic::Models::BetaCredentialLimitExceededErrorDetails, Anthropic::Models::BetaCredentialAlreadyExistsErrorDetails, Anthropic::Models::BetaCredentialHostInUseErrorDetails, Anthropic::Models::BetaCredentialReadOnlyErrorDetails, Anthropic::Models::Beta::Organization::BetaClaudeTagCredentialsNotEnabledErrorDetails, Anthropic::Models::Beta::Organization::BetaDomainLimitExceededErrorDetails, Anthropic::Models::Beta::Organization::BetaDomainAlreadyExistsErrorDetails, Anthropic::Models::Beta::Organization::BetaDomainReadOnlyErrorDetails]
      def self.new(error_code:, **args)
        case error_code.to_sym
        when :available_tools_limit_exceeded
          Anthropic::AvailableToolsLimitExceededErrorDetails.new(**args)
        when :claude_code_key_creator_not_member
          Anthropic::ClaudeCodeKeyCreatorNotMemberErrorDetails.new(**args)
        when :claude_code_version_too_old
          Anthropic::ClaudeCodeVersionTooOldErrorDetails.new(**args)
        when :cmek_key_disabled
          Anthropic::CMEKKeyDisabledErrorDetails.new(**args)
        when :cmek_key_network_blocked
          Anthropic::CMEKKeyNetworkBlockedErrorDetails.new(**args)
        when :cmek_not_approved
          Anthropic::CMEKNotApprovedErrorDetails.new(**args)
        when :compaction_block_ambiguous
          Anthropic::CompactionBlockAmbiguousErrorDetails.new(**args)
        when :compaction_block_misplaced
          Anthropic::CompactionBlockMisplacedErrorDetails.new(**args)
        when :compaction_content_mismatch
          Anthropic::CompactionContentMismatchErrorDetails.new(**args)
        when :compaction_incomplete_turn
          Anthropic::CompactionIncompleteTurnErrorDetails.new(**args)
        when :compaction_nothing_to_summarize
          Anthropic::CompactionNothingToSummarizeErrorDetails.new(**args)
        when :compaction_signature_invalid
          Anthropic::CompactionSignatureInvalidErrorDetails.new(**args)
        when :compaction_too_many_tool_references
          Anthropic::CompactionTooManyToolReferencesErrorDetails.new(**args)
        when :compaction_tool_changes_mismatch
          Anthropic::CompactionToolChangesMismatchErrorDetails.new(**args)
        when :image_dimensions_too_large
          Anthropic::ImageDimensionsTooLargeErrorDetails.new(**args)
        when :inference_geo_required
          Anthropic::InferenceGeoRequiredErrorDetails.new(**args)
        when :media_download_failed
          Anthropic::MediaDownloadFailedErrorDetails.new(**args)
        when :media_processing_failed
          Anthropic::MediaProcessingFailedErrorDetails.new(**args)
        when :organization_on_hold
          Anthropic::OrganizationOnHoldErrorDetails.new(**args)
        when :organization_url_fetch_disabled
          Anthropic::OrganizationURLFetchDisabledErrorDetails.new(**args)
        when :request_body_encoding_invalid
          Anthropic::RequestBodyEncodingInvalidErrorDetails.new(**args)
        when :request_body_encoding_unsupported
          Anthropic::RequestBodyEncodingUnsupportedErrorDetails.new(**args)
        when :request_json_values_limit_exceeded
          Anthropic::RequestJSONValuesLimitExceededErrorDetails.new(**args)
        when :thread_already_continued
          Anthropic::ThreadAlreadyContinuedErrorDetails.new(**args)
        when :thread_continue_in_flight
          Anthropic::ThreadContinueInFlightErrorDetails.new(**args)
        when :thread_fingerprint_mismatch
          Anthropic::ThreadFingerprintMismatchErrorDetails.new(**args)
        when :thread_unsupported_request
          Anthropic::ThreadUnsupportedRequestErrorDetails.new(**args)
        when :tool_name_conflict
          Anthropic::ToolNameConflictErrorDetails.new(**args)
        when :tool_reference_unresolved
          Anthropic::ToolReferenceUnresolvedErrorDetails.new(**args)
        when :user_profile_required
          Anthropic::UserProfileRequiredErrorDetails.new(**args)
        when :linked_organization_billing_unavailable
          Anthropic::LinkedOrganizationBillingUnavailableErrorDetails.new(**args)
        when :linked_organization_spend_limit_reached
          Anthropic::LinkedOrganizationSpendLimitReachedErrorDetails.new(**args)
        when :linked_billing_required
          Anthropic::LinkedBillingRequiredErrorDetails.new(**args)
        when :organization_media_urls_disabled
          Anthropic::OrganizationMediaURLsDisabledErrorDetails.new(**args)
        when :user_profile_billing_not_authorized
          Anthropic::UserProfileBillingNotAuthorizedErrorDetails.new(**args)
        when :user_profile_not_billable
          Anthropic::UserProfileNotBillableErrorDetails.new(**args)
        when :thread_not_found
          Anthropic::ThreadNotFoundErrorDetails.new(**args)
        when :skill_read_blocked_undecryptable
          Anthropic::SkillReadBlockedUndecryptableErrorDetails.new(**args)
        when :request_body_too_large_after_decoding
          Anthropic::RequestBodyTooLargeAfterDecodingErrorDetails.new(**args)
        when :contract_spend_limit_reached
          Anthropic::ContractSpendLimitReachedErrorDetails.new(**args)
        when :enforced_spend_limit_reached
          Anthropic::EnforcedSpendLimitReachedErrorDetails.new(**args)
        when :ramp_limit_exceeded
          Anthropic::RampLimitExceededErrorDetails.new(**args)
        when :schema_compilation_rate_limit_exceeded
          Anthropic::SchemaCompilationRateLimitExceededErrorDetails.new(**args)
        when :cmek_key_unreachable
          Anthropic::CMEKKeyUnreachableErrorDetails.new(**args)
        when :storage_not_ready
          Anthropic::StorageNotReadyErrorDetails.new(**args)
        when :compaction_unavailable
          Anthropic::CompactionUnavailableErrorDetails.new(**args)
        when :document_text_limit_exceeded
          Anthropic::DocumentTextLimitExceededErrorDetails.new(**args)
        when :workspace_human_review_disabled
          Anthropic::WorkspaceHumanReviewDisabledErrorDetails.new(**args)
        when :storage_quota_exceeded
          Anthropic::StorageQuotaExceededErrorDetails.new(**args)
        when :file_not_downloadable
          Anthropic::FileNotDownloadableErrorDetails.new(**args)
        when :file_expired
          Anthropic::FileExpiredErrorDetails.new(**args)
        when :cmek_context_unavailable
          Anthropic::CMEKContextUnavailableErrorDetails.new(**args)
        when :org_api_key_limit_exceeded
          Anthropic::Organization::OrgAPIKeyLimitExceededErrorDetails.new(**args)
        when :workspace_api_key_limit_exceeded
          Anthropic::Organization::WorkspaceAPIKeyLimitExceededErrorDetails.new(**args)
        when :api_key_requester_unconfirmed
          Anthropic::APIKeyRequesterUnconfirmedErrorDetails.new(**args)
        when :sandbox_egress_restricted
          Anthropic::SandboxEgressRestrictedErrorDetails.new(**args)
        when :user_profile_not_found
          Anthropic::UserProfileNotFoundErrorDetails.new(**args)
        when :external_key_in_workspace_policy
          Anthropic::Organization::ExternalKeyInWorkspacePolicyErrorDetails.new(**args)
        when :already_member
          Anthropic::Organization::AlreadyMemberErrorDetails.new(**args)
        when :cannot_invite_emails_with_unverified_domains
          Anthropic::Organization::CannotInviteEmailsWithUnverifiedDomainsErrorDetails.new(**args)
        when :email_domain_not_allowed
          Anthropic::Organization::EmailDomainNotAllowedErrorDetails.new(**args)
        when :invite_already_exists
          Anthropic::Organization::InviteAlreadyExistsErrorDetails.new(**args)
        when :org_member_limit_exceeded
          Anthropic::OrgMemberLimitExceededErrorDetails.new(**args)
        when :rbac_group_grants_owner_access
          Anthropic::Organization::RBACGroupGrantsOwnerAccessErrorDetails.new(**args)
        when :rbac_group_owner_access_unconfirmed
          Anthropic::Organization::RBACGroupOwnerAccessUnconfirmedErrorDetails.new(**args)
        when :cannot_remove_last_member
          Anthropic::Organization::CannotRemoveLastMemberErrorDetails.new(**args)
        when :concurrent_membership_change
          Anthropic::ConcurrentMembershipChangeErrorDetails.new(**args)
        when :external_key_validation_failed
          Anthropic::Organization::ExternalKeyValidationFailedErrorDetails.new(**args)
        when :external_key_validation_timed_out
          Anthropic::Organization::ExternalKeyValidationTimedOutErrorDetails.new(**args)
        when :key_profile_mismatch
          Anthropic::Organization::KeyProfileMismatchErrorDetails.new(**args)
        when :workspace_policy_violation
          Anthropic::Organization::WorkspacePolicyViolationErrorDetails.new(**args)
        when :external_key_changed
          Anthropic::Organization::ExternalKeyChangedErrorDetails.new(**args)
        when :workspace_created_incomplete
          Anthropic::Organization::WorkspaceCreatedIncompleteErrorDetails.new(**args)
        when :baa_confirmation_required
          Anthropic::Organization::BAAConfirmationRequiredErrorDetails.new(**args)
        when :storage_profile_mismatch
          Anthropic::Organization::StorageProfileMismatchErrorDetails.new(**args)
        when :user_profile_cleared
          Anthropic::Organization::UserProfileClearedErrorDetails.new(**args)
        when :change_outcome_unknown
          Anthropic::ChangeOutcomeUnknownErrorDetails.new(**args)
        when :storage_attached_during_archive
          Anthropic::Organization::StorageAttachedDuringArchiveErrorDetails.new(**args)
        when :workspace_member_limit_exceeded
          Anthropic::Organization::WorkspaceMemberLimitExceededErrorDetails.new(**args)
        when :compliance_api_in_use
          Anthropic::Organization::ComplianceAPIInUseErrorDetails.new(**args)
        when :organization_type_not_supported
          Anthropic::OrganizationTypeNotSupportedErrorDetails.new(**args)
        when :parent_organization_required
          Anthropic::ParentOrganizationRequiredErrorDetails.new(**args)
        when :rbac_role_not_found
          Anthropic::RBACRoleNotFoundErrorDetails.new(**args)
        when :unsupported_charset
          Anthropic::UnsupportedCharsetErrorDetails.new(**args)
        when :plugin_name_taken
          Anthropic::Organization::PluginNameTakenErrorDetails.new(**args)
        when :skill_name_taken
          Anthropic::SkillNameTakenErrorDetails.new(**args)
        when :registration_pending
          Anthropic::Organization::RegistrationPendingErrorDetails.new(**args)
        when :scan_failed
          Anthropic::Organization::ScanFailedErrorDetails.new(**args)
        when :scan_pending
          Anthropic::Organization::ScanPendingErrorDetails.new(**args)
        when :mcp_server_name_invalid
          Anthropic::BetaMCPServerNameInvalidErrorDetails.new(**args)
        when :resumption_request_changed
          Anthropic::Beta::BetaResumptionRequestChangedErrorDetails.new(**args)
        when :resumption_token_invalid
          Anthropic::Beta::BetaResumptionTokenInvalidErrorDetails.new(**args)
        when :resumption_token_required
          Anthropic::Beta::BetaResumptionTokenRequiredErrorDetails.new(**args)
        when :resumption_token_unusable
          Anthropic::Beta::BetaResumptionTokenUnusableErrorDetails.new(**args)
        when :organization_mcp_servers_disabled
          Anthropic::BetaOrganizationMCPServersDisabledErrorDetails.new(**args)
        when :resumption_token_check_unavailable
          Anthropic::Beta::BetaResumptionTokenCheckUnavailableErrorDetails.new(**args)
        when :environment_create_disabled
          Anthropic::Beta::BetaEnvironmentCreateDisabledErrorDetails.new(**args)
        when :environment_archived
          Anthropic::Beta::BetaEnvironmentArchivedErrorDetails.new(**args)
        when :invalid_config_type_change
          Anthropic::Beta::BetaInvalidConfigTypeChangeErrorDetails.new(**args)
        when :environment_update_disabled
          Anthropic::Beta::BetaEnvironmentUpdateDisabledErrorDetails.new(**args)
        when :heartbeat_precondition_failed
          Anthropic::Beta::Environments::BetaHeartbeatPreconditionFailedErrorDetails.new(**args)
        when :invalid_metadata
          Anthropic::Beta::BetaInvalidMetadataErrorDetails.new(**args)
        when :authorization_check_unavailable
          Anthropic::Beta::BetaAuthorizationCheckUnavailableErrorDetails.new(**args)
        when :eligibility_list_not_found
          Anthropic::Beta::UserProfiles::BetaEligibilityListNotFoundErrorDetails.new(**args)
        when :eligibility_list_file_retired
          Anthropic::Beta::UserProfiles::BetaEligibilityListFileRetiredErrorDetails.new(**args)
        when :grant_required
          Anthropic::Beta::Organization::BetaGrantRequiredErrorDetails.new(**args)
        when :organization_not_eligible
          Anthropic::Beta::BetaOrganizationNotEligibleErrorDetails.new(**args)
        when :provider_not_allowed
          Anthropic::Beta::Organization::BetaProviderNotAllowedErrorDetails.new(**args)
        when :unsupported_region
          Anthropic::Beta::Organization::BetaUnsupportedRegionErrorDetails.new(**args)
        when :storage_already_registered
          Anthropic::Beta::Organization::BetaStorageAlreadyRegisteredErrorDetails.new(**args)
        when :invalid_storage_arn
          Anthropic::Beta::Organization::BetaInvalidStorageARNErrorDetails.new(**args)
        when :external_storage_in_use
          Anthropic::Beta::Organization::BetaExternalStorageInUseErrorDetails.new(**args)
        when :external_storage_in_workspace_policy
          Anthropic::Beta::Organization::BetaExternalStorageInWorkspacePolicyErrorDetails.new(**args)
        when :storage_verification_failed
          Anthropic::Beta::Organization::BetaStorageVerificationFailedErrorDetails.new(**args)
        when :external_key_not_found
          Anthropic::BetaExternalKeyNotFoundErrorDetails.new(**args)
        when :external_key_provider_mismatch
          Anthropic::BetaExternalKeyProviderMismatchErrorDetails.new(**args)
        when :gcp_project_not_verified
          Anthropic::BetaGCPProjectNotVerifiedErrorDetails.new(**args)
        when :region_not_supported
          Anthropic::BetaRegionNotSupportedErrorDetails.new(**args)
        when :storage_not_approved
          Anthropic::BetaStorageNotApprovedErrorDetails.new(**args)
        when :gcp_project_controlled_by_another_organization
          Anthropic::BetaGCPProjectControlledByAnotherOrganizationErrorDetails.new(**args)
        when :storage_in_use
          Anthropic::BetaStorageInUseErrorDetails.new(**args)
        when :cannot_sign_out_primary_owner
          Anthropic::Beta::Organization::BetaCannotSignOutPrimaryOwnerErrorDetails.new(**args)
        when :cannot_sign_out_self
          Anthropic::Beta::Organization::BetaCannotSignOutSelfErrorDetails.new(**args)
        when :organization_not_enrolled_in_beta
          Anthropic::BetaOrganizationNotEnrolledInBetaErrorDetails.new(**args)
        when :cannot_sign_out_managed_member
          Anthropic::Beta::Organization::BetaCannotSignOutManagedMemberErrorDetails.new(**args)
        when :cannot_sign_out_membership_admin
          Anthropic::Beta::Organization::BetaCannotSignOutMembershipAdminErrorDetails.new(**args)
        when :cannot_sign_out_owner
          Anthropic::Beta::Organization::BetaCannotSignOutOwnerErrorDetails.new(**args)
        when :cannot_sign_out_privileged_member
          Anthropic::Beta::Organization::BetaCannotSignOutPrivilegedMemberErrorDetails.new(**args)
        when :approval_required
          Anthropic::Beta::BetaApprovalRequiredErrorDetails.new(**args)
        when :external_storage_not_available
          Anthropic::Beta::Organization::BetaExternalStorageNotAvailableErrorDetails.new(**args)
        when :human_review_not_available
          Anthropic::Beta::BetaHumanReviewNotAvailableErrorDetails.new(**args)
        when :human_review_on_with_external_storage
          Anthropic::Beta::Organization::BetaHumanReviewOnWithExternalStorageErrorDetails.new(**args)
        when :storage_capacity_reached
          Anthropic::Beta::Organization::BetaStorageCapacityReachedErrorDetails.new(**args)
        when :storage_not_attachable
          Anthropic::Beta::Organization::BetaStorageNotAttachableErrorDetails.new(**args)
        when :transcripts_storage_required
          Anthropic::Beta::Organization::BetaTranscriptsStorageRequiredErrorDetails.new(**args)
        when :storage_attach_limit_reached
          Anthropic::Beta::Organization::BetaStorageAttachLimitReachedErrorDetails.new(**args)
        when :storage_profile_still_required
          Anthropic::Beta::Organization::BetaStorageProfileStillRequiredErrorDetails.new(**args)
        when :storage_changed_concurrently
          Anthropic::Beta::Organization::BetaStorageChangedConcurrentlyErrorDetails.new(**args)
        when :workspace_changed_concurrently
          Anthropic::Beta::Organization::BetaWorkspaceChangedConcurrentlyErrorDetails.new(**args)
        when :ip_not_in_allowed_range
          Anthropic::BetaIPNotInAllowedRangeErrorDetails.new(**args)
        when :ip_allowlist_cannot_remove_last_range
          Anthropic::Beta::Organization::BetaIPAllowlistCannotRemoveLastRangeErrorDetails.new(**args)
        when :ip_allowlist_duplicate_range
          Anthropic::Beta::Organization::BetaIPAllowlistDuplicateRangeErrorDetails.new(**args)
        when :ip_allowlist_range_too_broad
          Anthropic::Beta::Organization::BetaIPAllowlistRangeTooBroadErrorDetails.new(**args)
        when :ip_allowlist_too_many_changes
          Anthropic::Beta::Organization::BetaIPAllowlistTooManyChangesErrorDetails.new(**args)
        when :ip_allowlist_too_many_ranges
          Anthropic::Beta::Organization::BetaIPAllowlistTooManyRangesErrorDetails.new(**args)
        when :ip_allowlist_would_lock_out
          Anthropic::Beta::Organization::BetaIPAllowlistWouldLockOutErrorDetails.new(**args)
        when :ip_allowlist_changes_disabled
          Anthropic::Beta::Organization::BetaIPAllowlistChangesDisabledErrorDetails.new(**args)
        when :ip_allowlist_busy
          Anthropic::Beta::Organization::BetaIPAllowlistBusyErrorDetails.new(**args)
        when :ip_allowlist_version_mismatch
          Anthropic::Beta::Organization::BetaIPAllowlistVersionMismatchErrorDetails.new(**args)
        when :report_page_too_large
          Anthropic::Beta::BetaReportPageTooLargeErrorDetails.new(**args)
        when :too_many_report_groups
          Anthropic::Beta::BetaTooManyReportGroupsErrorDetails.new(**args)
        when :spend_limits_admin_api_writes_not_enabled
          Anthropic::Beta::Organization::BetaSpendLimitsAdminAPIWritesNotEnabledErrorDetails.new(**args)
        when :too_many_connectors
          Anthropic::Beta::Organization::BetaTooManyConnectorsErrorDetails.new(**args)
        when :too_many_connector_requests
          Anthropic::Beta::Organization::BetaTooManyConnectorRequestsErrorDetails.new(**args)
        when :connector_previously_removed
          Anthropic::Beta::Organization::BetaConnectorPreviouslyRemovedErrorDetails.new(**args)
        when :connector_request_denied
          Anthropic::Beta::Organization::BetaConnectorRequestDeniedErrorDetails.new(**args)
        when :connector_requires_setup
          Anthropic::Beta::Organization::BetaConnectorRequiresSetupErrorDetails.new(**args)
        when :connector_unavailable
          Anthropic::Beta::Organization::BetaConnectorUnavailableErrorDetails.new(**args)
        when :legal_attestation_required
          Anthropic::Beta::BetaLegalAttestationRequiredErrorDetails.new(**args)
        when :block_not_removed
          Anthropic::Beta::Organization::BetaBlockNotRemovedErrorDetails.new(**args)
        when :connector_request_approved
          Anthropic::Beta::Organization::BetaConnectorRequestApprovedErrorDetails.new(**args)
        when :block_not_recorded
          Anthropic::Beta::Organization::BetaBlockNotRecordedErrorDetails.new(**args)
        when :tag_key_not_list
          Anthropic::Beta::Organization::Apps::BetaTagKeyNotListErrorDetails.new(**args)
        when :invalid_tag_value
          Anthropic::Beta::BetaInvalidTagValueErrorDetails.new(**args)
        when :tag_key_archived
          Anthropic::Beta::Organization::Apps::BetaTagKeyArchivedErrorDetails.new(**args)
        when :too_many_listed_tag_values
          Anthropic::Beta::Organization::Apps::BetaTooManyListedTagValuesErrorDetails.new(**args)
        when :tag_value_archived
          Anthropic::Beta::Organization::Apps::BetaTagValueArchivedErrorDetails.new(**args)
        when :tag_value_not_on_list
          Anthropic::Beta::Organization::Apps::BetaTagValueNotOnListErrorDetails.new(**args)
        when :too_many_unlisted_tag_values
          Anthropic::Beta::Organization::Apps::BetaTooManyUnlistedTagValuesErrorDetails.new(**args)
        when :unknown_tag_key
          Anthropic::Beta::Organization::Apps::BetaUnknownTagKeyErrorDetails.new(**args)
        when :request_body_timeout
          Anthropic::BetaRequestBodyTimeoutErrorDetails.new(**args)
        when :settings_document_limit_exceeded
          Anthropic::Beta::Organization::ClaudeCode::BetaSettingsDocumentLimitExceededErrorDetails.new(**args)
        when :settings_history_limit_exceeded
          Anthropic::Beta::Organization::ClaudeCode::BetaSettingsHistoryLimitExceededErrorDetails.new(**args)
        when :cmek_feature_unsupported
          Anthropic::Beta::Organization::ClaudeCode::BetaCMEKFeatureUnsupportedErrorDetails.new(**args)
        when :rbac_group_managed_settings_not_found
          Anthropic::Beta::Organization::ClaudeCode::BetaRBACGroupManagedSettingsNotFoundErrorDetails.new(
            **args
          )
        when :rbac_group_order_limit_exceeded
          Anthropic::Beta::Organization::ClaudeCode::BetaRBACGroupOrderLimitExceededErrorDetails.new(**args)
        when :rbac_group_not_found
          Anthropic::Beta::Organization::BetaRBACGroupNotFoundErrorDetails.new(**args)
        when :slack_channel_set_up_settings_refused
          Anthropic::Beta::Organization::BetaSlackChannelSetUpSettingsRefusedErrorDetails.new(**args)
        when :api_key_scope_missing
          Anthropic::Beta::Organization::BetaAPIKeyScopeMissingErrorDetails.new(**args)
        when :claude_tag_writes_not_enabled
          Anthropic::Beta::Organization::BetaClaudeTagWritesNotEnabledErrorDetails.new(**args)
        when :compliance_configuration_restricted
          Anthropic::Beta::Organization::BetaComplianceConfigurationRestrictedErrorDetails.new(**args)
        when :organization_level_scoped_api_key_required
          Anthropic::Beta::Organization::BetaOrganizationLevelScopedAPIKeyRequiredErrorDetails.new(**args)
        when :environment_not_found
          Anthropic::Beta::BetaEnvironmentNotFoundErrorDetails.new(**args)
        when :slack_channel_set_up_environment_not_found
          Anthropic::Beta::Organization::BetaSlackChannelSetUpEnvironmentNotFoundErrorDetails.new(**args)
        when :slack_channel_set_up_settings_conflict
          Anthropic::Beta::Organization::BetaSlackChannelSetUpSettingsConflictErrorDetails.new(**args)
        when :bundle_limit_exceeded
          Anthropic::Beta::Organization::BetaBundleLimitExceededErrorDetails.new(**args)
        when :cmek_not_ruled_out
          Anthropic::BetaCMEKNotRuledOutErrorDetails.new(**args)
        when :cmek_operation_unsupported
          Anthropic::BetaCMEKOperationUnsupportedErrorDetails.new(**args)
        when :remote_sessions_not_enabled
          Anthropic::BetaRemoteSessionsNotEnabledErrorDetails.new(**args)
        when :bundle_attachment_not_supported
          Anthropic::Beta::Organization::BetaBundleAttachmentNotSupportedErrorDetails.new(**args)
        when :bundle_on_call
          Anthropic::Beta::Organization::BetaBundleOnCallErrorDetails.new(**args)
        when :plugin_limit_exceeded
          Anthropic::Beta::Organization::BetaPluginLimitExceededErrorDetails.new(**args)
        when :plugin_not_available
          Anthropic::Beta::Organization::BetaPluginNotAvailableErrorDetails.new(**args)
        when :repository_limit_exceeded
          Anthropic::Beta::Organization::BetaRepositoryLimitExceededErrorDetails.new(**args)
        when :repository_not_available
          Anthropic::Beta::Organization::BetaRepositoryNotAvailableErrorDetails.new(**args)
        when :repository_read_only
          Anthropic::Beta::Organization::BetaRepositoryReadOnlyErrorDetails.new(**args)
        when :repository_renamed
          Anthropic::Beta::Organization::BetaRepositoryRenamedErrorDetails.new(**args)
        when :repository_writable
          Anthropic::Beta::Organization::BetaRepositoryWritableErrorDetails.new(**args)
        when :credential_auth_required
          Anthropic::BetaCredentialAuthRequiredErrorDetails.new(**args)
        when :credential_host_not_allowed
          Anthropic::BetaCredentialHostNotAllowedErrorDetails.new(**args)
        when :credential_host_restricted
          Anthropic::BetaCredentialHostRestrictedErrorDetails.new(**args)
        when :credential_limit_exceeded
          Anthropic::BetaCredentialLimitExceededErrorDetails.new(**args)
        when :credential_already_exists
          Anthropic::BetaCredentialAlreadyExistsErrorDetails.new(**args)
        when :credential_host_in_use
          Anthropic::BetaCredentialHostInUseErrorDetails.new(**args)
        when :credential_read_only
          Anthropic::BetaCredentialReadOnlyErrorDetails.new(**args)
        when :claude_tag_credentials_not_enabled
          Anthropic::Beta::Organization::BetaClaudeTagCredentialsNotEnabledErrorDetails.new(**args)
        when :domain_limit_exceeded
          Anthropic::Beta::Organization::BetaDomainLimitExceededErrorDetails.new(**args)
        when :domain_already_exists
          Anthropic::Beta::Organization::BetaDomainAlreadyExistsErrorDetails.new(**args)
        when :domain_read_only
          Anthropic::Beta::Organization::BetaDomainReadOnlyErrorDetails.new(**args)
        else
          raise ArgumentError, "unknown error_code: #{error_code}"
        end
      end
    end
  end
end
