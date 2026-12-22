# Changelog

## [2.25.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.24.0...v2.25.0) (2026-12-22)

### Features

* **api:** add schema_enforcement_failed to the beta stop_details types
* **api:** add support for Claude Tag Bundle credentials and domains
* **api:** add support for creating and renaming Claude Tag Bundles
* **api:** add support for resumption and server timeouts

  Send the `resumption-2026-10-08` beta and enable `resumption` to continue a response that stopped at a limit. `server_timeout_minutes` sets how long the server works on a request. In the beta types, `stop_details` is now a union, so check its type before reading a refusal's fields.

* **middleware:** add BetaAutoResumeMiddleware
* **streaming:** handle incomplete blocks and replayed output

  For a block that was cut off, `ContentBlockStopEvent#content_block` is an `incomplete_*` block, and the RBI and RBS types include those blocks.

* **threads:** resume a turn from its token


### Bug Fixes

* **streaming:** leave the message alone when a content block delta has an unknown type
* **threads:** send the contents of an open file in a message that follows a reply or replaces the history
* **tools:** continue a paused turn before a new tool runner sends tool changes or a compaction
* **tools:** drop the partial reply of a thread's stream that was left
* **tools:** send the contents of a rewound `File` from an earlier turn


### Chores

* **docs:** describe how analytics reports round date ranges
* **internal:** keep the AWS client's refused requests as they are in released versions


### Documentation

* **api:** describe who can set Workspace safeguards_storage to none
* **api:** say when analytics reports withhold a former member's email address
* use Claude Opus 5.6 and Sonnet 5.6 in examples

## [2.24.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.23.0...v2.24.0) (2026-12-21)

### Features

* **api:** add claude-opus-5-6, claude-sonnet-5-6, the schema_enforcement_failed stop reason, and thinking titles (beta)
* **api:** add resource-named ID fields to more delete responses and deprecate `id`
* **api:** add support for Academy enrollments
* **api:** add the cmek_not_approved error code to message creation
* **api:** remove the endpoint that deletes Admin API keys


### Bug Fixes

* **client:** send every `client.request` call from the Bedrock, Vertex and AWS clients


### Documentation

* **api:** note that adjacent AI research can trigger frontier_llm refusals
* **api:** say which credentials can read a compliance review item
* **api:** update the frontier_llm refusal category description

## [2.23.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.22.0...v2.23.0) (2026-12-18)

### Features

* **api:** add Claude Science to the product filter of the usage and cost reports
* **api:** add connector file upload and download counts to user analytics
* **api:** add each user's tagged request count to the analytics users report
* **api:** add images in MCP tool results

  Send `mcp-client-2026-11-21` in place of earlier MCP beta headers. In the beta types, the items of `mcp_tool_result` content are now text or image blocks, so code that assumes text needs to check each item's type.

* **api:** add none to Workspace safeguards_storage for zero data retention
* **api:** add organization_mcp_servers_disabled and organization_media_urls_disabled error codes
* **api:** add resource-named ID fields to Claude Tag delete responses and deprecate `id`
* **api:** add the schema_compilation_rate_limit_exceeded error code
* **client:** accept `proxy`, `stream_idle_timeout` and `webhook_key` on cloud clients


### Bug Fixes

* **api:** declare organization_mcp_servers_disabled and organization_media_urls_disabled as 403 errors
* **bedrock:** send betas in the request body

  Betas from `betas:`, `extra_headers`, `ANTHROPIC_CUSTOM_HEADERS` and helpers now take effect, so one that Amazon Bedrock doesn't support fails the request.

* **types:** add the missing keyword parameters to the signatures of beta.messages.tool_runner


### Chores

* **api:** deprecate five webhook event types that are never sent
* **api:** remove deprecated beta header values

  Delete `message-batches-2024-09-24`, `prompt-caching-2024-07-31`, `pdfs-2024-09-25`, `token-counting-2024-11-01`, `token-efficient-tools-2025-02-19`, `extended-cache-ttl-2025-04-11`, `cache-diagnosis-2026-04-07` and `ce-user-management-2026-07-13` from your requests. `files-api-2025-04-14` and `skills-2025-10-02` select the beta response shapes, so pass them as strings until you have followed the [Files API](https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14) and [Skills](https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02) migration guides.

* **docs:** clarify sandbox, skill and S3 descriptions on Amazon Bedrock
* **docs:** reword the transcripts_storage_required error description
* **internal:** add file system and process modules
* **internal:** move the clients for other platforms out of `lib/anthropic/helpers`
* **internal:** remove unreleased code
* **internal:** update internal modules


### Documentation

* **api:** attaching safeguards storage turns retention on with zero data retention
* improve the documentation of the messages helper methods


### Refactors

* **credentials:** read credential and config files through the internal file system module

  A profile name may now contain any character that a file name may, such as a leading dot, and a credentials file may be a symlink.
  A credentials file is now refused if its group or other users can access it in any way, or if it belongs to another user who is not root.
  A config file or `active_config` is now refused if other users can change it, or if it belongs to another user who is not root.
  `Anthropic::Client.new` raises `ConfigurationError` for one that it would use, the default profile's included.
  Writing a credentials file no longer changes the mode of a directory that already exists.
  Any file system error on an identity token file now raises `ConfigurationError`.

## [2.22.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.21.0...v2.22.0) (2026-12-16)

### Features

* **api:** add IAM user and root user caller types for Amazon Bedrock
* **api:** add plugin IDs to organization plugin analytics
* **api:** add support for telemetry destinations outside beta
* **api:** remove deprecated fields from beta telemetry destinations

  The beta telemetry destinations resource no longer sends a beta value by default and has the same fields as the generally available API.

  Read `last_error`, `last_error_at` and `last_success_at` under `delivery_health.traces` instead of directly under `delivery_health`. The API's response to a delete has `telemetry_destination_id` instead of `id`.

* **bedrock:** support token counting on the Bedrock client


### Bug Fixes

* **api:** hide a webhook's new URL in debug output
* **client:** correct the token usage reported for server-side and streamed fallbacks, including on OpenTelemetry spans


### Chores

* **docs:** clarify when Compliance Access Keys are accepted
* **docs:** describe plugin retry codes, scan findings and rate limits
* **docs:** name flat fees as a case where the Analytics API model field is null
* **docs:** update field descriptions for Amazon Bedrock
* **docs:** use us-east-1 in the External Storage region examples
* **internal:** generate the clients for other platforms
* **internal:** let middleware send a request as a call of its own
* **internal:** make the lint for file and process calls more precise
* **internal:** update code owners


### Documentation

* **api:** clarify compaction block descriptions

## [2.21.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.20.0...v2.21.0) (2026-12-14)

### Features

* **api:** add `skill_id`, `message_batch_id` and similar fields to delete responses and deprecate their `id`
* **api:** add allow_on_chats_and_sessions to Project tag keys
* **api:** add chat and session tags to the usage and cost reports
* **api:** add Claude Meetings to the product filter of the usage and cost reports
* **api:** add named resource IDs such as session_id to webhook event data and deprecate data.id
* **api:** add read-only repositories to Claude Tag Bundles
* **api:** add support for plugins and plugin marketplaces outside beta

  The beta plugins methods and commands no longer send the
  ce-plugins-2026-09-01 beta header, which the API no longer needs.

  In the SDK libraries, for beta callers: the errors and details types for
  plugin_name_taken, registration_pending, scan_failed, scan_pending,
  skill_name_taken and unsupported_charset lose their Beta prefix and move out of
  the beta namespace. Plugin types that were nested under each use are now shared
  named types. An installation setting's target no longer has an
  organization_member variant. Names for the gitlab
  marketplace source and the cli component type now follow each language's
  spelling of GitLab and CLI.

  content_scan.reason is now an enum, and its values change from kebab-case to
  snake_case: credential-exposure becomes credential_exposure. Code that
  compares the old strings stops matching, with no error.

  In the SDK libraries and the CLI, the beta method and command that write a
  plugin's installation setting are renamed from set to update, the name they
  have outside beta.

  Names with the word sha now follow each language's spelling of SHA: commit_sha
  and last_sync_read_sha on plugin marketplaces, and sha on the beta Managed
  Agents commit checkout.

* **api:** add telemetry_destination_id to the telemetry destination delete response and deprecate id
* **api:** add the mcp_server_name_invalid error code
* **api:** filter the API key list by type and principal, list Admin API keys, and add `key_type`
* **api:** read, update and delete Admin API keys
* **api:** report automatic approvals of spend-limit increases
* **client:** add the refusal category to OpenTelemetry spans


### Bug Fixes

* **api:** accept null traces when creating telemetry destinations
* **api:** document the storage_quota_exceeded error on Skills uploads
* **tools:** accept `Anthropic::BaseTool` instances in the Sorbet signature of `tool_runner`

  The signature also accepts every tool type that `create` accepts.


### Performance Improvements

* **helpers:** conform a model class's output schema once

  The schema sent for a model class given as `output_config[:format]`, or as the deprecated `output_format`, is now exactly what `Model.to_json_schema` returns.
  A class that overrides `to_json_schema` has its result sent as returned.
  A schema that a second pass used to change again is sent after one pass: that takes a structural keyword written by hand, such as `all_of:` or `type:` in a field's options, or a field type of your own.


### Chores

* **api:** deprecate three delivery_health fields on telemetry destinations
* **docs:** clarify when thinking deltas include estimated_tokens
* **docs:** end shortened parameter descriptions at a sentence
* **docs:** note deprecated fields in doc comments and help text
* **internal:** read boolean client options from the environment in one way
* **internal:** reword how error details are read
* **internal:** use newer TLS settings in CI
* **internal:** use relative constant names

## [2.20.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.19.0...v2.20.0) (2026-12-10)

### Features

* **api:** add claude.ai Project filtering and grouping to the usage and cost reports
* **api:** add delivery_health.traces to beta telemetry destinations
* **api:** add Project tag filtering and grouping to the usage and cost reports
* **api:** add support for Project tags in the Admin API


### Bug Fixes

* **client:** record the created resource's ID on spans for union responses


### Chores

* **docs:** clarify plugin usage and unified chat counts in analytics
* **docs:** correct the descriptions of plugin warnings and `reach`

  A warning in a marketplace validation report can be a note that leaves nothing out of the plugin. The descriptions no longer say that every warning is something left out.

  A shell command marked with `!` in the text of a plugin's skills or commands can make the plugin's `reach` `privileged`. The description of `reach` now says so.

* **docs:** simplify descriptions of analytics counts
* **docs:** state the 456-day limit on how far back usage reports can start
* **internal:** reformat the generated code
* **internal:** run the dependency versions workflow only in anthropics/anthropic-sdk-ruby
* **internal:** support per-branch baselines in breaking change detection
* **internal:** tell reviewers how public names are cased


### Documentation

* **api:** clarify when linked_billing_required is returned

## [2.19.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.18.0...v2.19.0) (2026-12-09)

### Features

* **api:** add async tools and Managed Agents custom tool policies

  Adds `status` on tool results, the `wait_20261101` tool and `capabilities.async_tools`. Managed Agents gains `async_tools` on sessions and deployments, and `permission_policy` on custom tools.

* **api:** add Claude Tag Bundle repositories and plugins endpoints
* **api:** add compliance_api_in_use error for compliance settings updates
* **api:** add Connectors, Connector Requests and Connector Request Blocks to the Admin API
* **api:** add cryptanalysis refusal category
* **api:** add error codes for JSON value and document text limits
* **api:** add session error types for images and documents that an agent went on without
* **api:** add support for reading and replacing the IP allowlist
* **api:** add the baa_confirmation_required error to workspace create and update
* **api:** add the inference_geo_required error code to messages
* **api:** add the linked_billing_required error code
* **api:** add the media_download_failed and media_processing_failed error codes
* **api:** name the compliance review case action refusal


### Bug Fixes

* **client:** enable TCP keep-alive
* **client:** stop ending active streams after 10 minutes

  The default timeout now limits a streaming call only until the stream opens. A stream that receives no data for 5 minutes fails with `APITimeoutError`. The new `stream_idle_timeout` option changes that limit, and `nil` removes it. A `timeout` that you set still limits the whole stream.

* **google-cloud:** send compliance routes to the organization endpoint
* **threads:** keep threading when `thread_not_found` follows a change to the request


### Chores

* **api:** remove retired Claude Mythos Preview model
* **docs:** add deprecation messages to deprecated fields
* **docs:** clarify what the Analytics file count includes
* **docs:** clarify when a plugin's skill name is already taken
* **docs:** drop workspace removal advice from telemetry destinations
* **docs:** say that Managed Agents keeps queued messages after an error
* **docs:** use valid dates in Analytics API examples


### Documentation

* **api:** list the supported order_by values for the analytics endpoints
* **api:** name the action that a compliance review case records
* **api:** say what to check when storage_not_ready lasts
* name the current permission for detaching External Storage

## [2.18.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.17.0...v2.18.0) (2026-12-07)

### Features

* **api:** add plugin_id to organization skills analytics
* **api:** add policy attestations and eligibility lists to beta user profiles

  The beta user profiles resource no longer sends a beta value by default and has the same fields as the generally available resource, plus policy_attestations. It keeps the enrollment URL method.

  Added: policy_attestations, eligibility list methods (list, retrieve, download), programs, enforcement_status, enforcement_actions and a filter on enforcement status when listing.

  Removed: trust_grants and its type, external_id and external_user_onboarded_at. Use programs, external_user_details.reference_id and external_user_details.onboarded_at.

  To read or write policy_attestations, pass the beta value platform-efs-attestation-2026-11-05. Each value is an object, or null to withdraw it. The eligibility list methods send that beta value themselves. Passing user-profiles-2026-08-18 or user-profiles-2026-09-04 returns that older format, which these types do not describe.

* **api:** add storage_capacity_reached error code on workspaces
* **api:** add typed errors for the eligibility list methods
* **api:** add user_profile_ids filter to list workspaces


### Bug Fixes

* **api:** mark more credentials and credential-bearing URLs as sensitive

  Covers webhook endpoint URLs and signing secrets, the organization tunnel token, the self-hosted work secret, the Messages MCP server URL and token, and user profile URLs.

* **client:** keep an error's status when its body is cut off

  An API error whose body was cut off by a dropped connection could raise `APIConnectionError`. It now raises the error for its status, such as `BadRequestError`, and is retried as that status says.

* **client:** raise APIConnectionError when a connection drops during a credentials request

  This covers the workload identity token exchange, the Google token request of the Vertex and Google Cloud clients, and the AWS credentials refresh of the AWS and Bedrock clients. Code that rescues the `Net::HTTP`, Google or AWS error of a dropped credentials request should rescue `APIConnectionError` (`APITimeoutError` for a timeout) instead. The original error is its `cause`.

  The Google and AWS clients now retry such a request like any other connection error, and an early token refresh that is dropped keeps using the cached token while it is still valid. The 30 second timeout of the token exchange now covers the whole request, not each read.

* **client:** send path parameters only in the path
* **helpers:** fold compaction_delta into the replayed compaction block
* **pagination:** auto-paging continues past an empty page while last_id is set
* **tools:** copy the caller's messages array in the tool runner

  The array you pass as `messages` no longer gains the run's tool calls and results. Read them from `runner.params[:messages]`.


### Performance Improvements

* **schema:** convert model classes and tools to JSON schemas faster
* **tracing:** stop deep-copying the JSON schema of a structured-output request on every call


### Chores

* **docs:** clarify that a service account's roles limit its org:admin token
* **docs:** clarify when a user profile can be deleted
* **docs:** correct the availability note on the project usage endpoint
* **docs:** reword Claude Code managed settings descriptions
* **docs:** update telemetry destination descriptions


### Documentation

* **api:** say which user a compliance review item's actor names

## [2.17.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.16.0...v2.17.0) (2026-12-03)

### Features

* **api:** add the beta analytics list of projects in the new projects experience
* **api:** add the organization_url_fetch_disabled error code


### Bug Fixes

* **client:** free the connection of a response that middleware drops

  A middleware that replaced a response, or called the next handler twice, left the unread response holding its pooled connection, so later requests could time out waiting for one.

  After a redirect to another origin, a retry no longer relies on the request's `metadata` to keep the credentials off.

* **client:** hide secret values in inspect and to_s

  A property that the API marks as sensitive now prints `"REDACTED"` in `inspect`, `pp` and `to_s`. Read its value with its reader method.

* **client:** include the caller's frames in connection error backtraces
* **client:** keep a request body's encoding when the request is sent again

  A retry or a redirect now sends the same bytes as the first attempt, so a multipart upload keeps its boundary.

  An upload that holds an IO still can't be sent twice. Its second attempt now has an empty body, where it had an empty file part.

* **client:** name the host, cause and timeout in connection error messages
* **client:** raise the connection error when a response body is cut short

  A successful response that ends before the length in its `Content-Length` header used to be taken for a complete one: a JSON response raised `JSON::ParserError`, and a binary response was returned truncated with no error.
  Both now raise `Anthropic::Errors::APIConnectionError`, with the `EOFError` as its `cause`.
  Code that rescues `JSON::ParserError` to handle a dropped connection should rescue `Anthropic::Errors::APIConnectionError` instead.

* **client:** retry when the connection drops while the response body is read

  A call that returns a parsed response is now sent again, up to `max_retries`, when the connection drops or times out partway through the response body. Before, it raised `APIConnectionError` after one request.

  A stream is not sent again. Neither is a call whose response has `x-should-retry: false`.

* **client:** send a request body that a middleware edited between two sends
* **client:** use the API's error message, not the whole response body, as the error message

  The error of a stream's error event now has the URL that was sent, not the URL from before a redirect or from before the Bedrock or Vertex client changed it.

* **credentials:** keep a base URL's password out of token endpoint errors


### Chores

* **docs:** clarify what a federation rule's match must contain
* **docs:** update example request bodies
* **docs:** use example.com in example email addresses
* **internal:** check formatting in CI
* **internal:** check formatting with the hash-locked gems
* **internal:** lock the formatter gems by hash
* **tests:** cover the URL of a stream's error event on the Bedrock and Vertex clients


### Documentation

* **api:** clarify that max_tokens applies to each model call
* **api:** clarify when SCIM-provisioned RBAC groups can be changed
* **api:** say to retry storage_not_ready in a minute

## [2.16.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.15.0...v2.16.0) (2026-12-01)

### Features

* **api:** add support for Claude Managed Agents on Amazon Bedrock
* **api:** add the storage_not_ready error code


### Performance Improvements

* **client:** decode large streaming events faster

## [2.15.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.14.0...v2.15.0) (2026-11-30)

### Features

* **api:** add api_key_requester_unconfirmed error code to the Admin API
* **api:** add error codes for cost report size limits
* **api:** add the user_profile_cleared error code to workspace updates


### Bug Fixes

* **client:** refuse the Admin API on Vertex and Bedrock with a clear error


### Chores

* **api:** remove retired Claude Sonnet 4.5 models
* **docs:** clarify which speed needs the fast mode beta header
* **docs:** explain the compliance review policy category values

## [2.14.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.13.0...v2.14.0) (2026-11-24)

### Features

* **api:** add Google-managed data controls for Google Cloud projects
* **api:** add Google-managed data controls for user profiles
* **api:** add support for compliance review cases, notices, and items


### Bug Fixes

* **client:** send fractional seconds in date-time params


### Chores

* **docs:** name both causes of the tool use limit error
* **docs:** update example workspace and API key IDs

## [2.13.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.12.0...v2.13.0) (2026-11-23)

### Features

* **api:** add an error code to Message Batches creation
* **api:** add External Storage to the Admin API beta
* **api:** add webhook events for external storage failure and recovery


### Chores

* **api:** mark Claude Opus 4.5 as deprecated (end-of-life January 22, 2027)
* **docs:** clarify when plugin archive downloads are recorded and who gave a share
* **docs:** correct organization-type notes in usage and cost reports
* **docs:** describe the user profile endpoints and link to the guide
* **docs:** use realistic example values in more request bodies


### Documentation

* **api:** shorten the human_review description

## [2.12.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.11.0...v2.12.0) (2026-11-20)

### Features

* **api:** add the image_dimensions_too_large error code


### Bug Fixes

* **bedrock:** send the user profile ID in the request body

  Amazon Bedrock reads `user_profile_id` from the request body and ignores the `anthropic-user-profile-id` header, so a profile ID given to `Anthropic::BedrockClient` was not applied. `Anthropic::BedrockClient` now moves it into the body of Messages requests and no longer sends the header. A `user_profile_id` already in the body takes priority over the header.

  Some models on Bedrock do not support user profiles. A request to one of them with a profile ID now fails with a 400 error; before, the ID was ignored. Leave the ID off requests to those models.


### Chores

* **docs:** clarify billing_policy in batches and two billing errors

## [2.11.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.10.0...v2.11.0) (2026-11-19)

### Features

* **api:** add Claude Code managed settings to the Admin API
* **api:** add the sandbox_egress_restricted error to Admin API plugin methods


### Bug Fixes

* **client:** return the bytes of downloaded JSON and JSONL files


### Chores

* **docs:** explain how the input-token rate limit types differ
* **docs:** name Claude Security in the usage and cost report descriptions
* **docs:** note that a Google Cloud external key's provider and key_name can't be changed

## [2.10.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.9.0...v2.10.0) (2026-11-17)

### Features

* **api:** add beta support for the billing_policy request parameter
* **api:** add contract_spend_limit_reached error code to messages
* **api:** add error codes for linked billing refusals
* **api:** add the user_profile_billing_not_authorized error code
* **api:** add webhook events for external key failure and recovery


### Bug Fixes

* **bedrock:** refresh temporary AWS credentials
* **client:** encode spaces in query strings as %20

  The AWS SigV4 signature of a request now matches its query string when a parameter contains a space.

* **client:** send API property names from hashes in unions without a discriminator


### Chores

* **api:** rename error data models, deprecating the old names
* **docs:** clarify which AWS KMS keys a workspace can use on Claude Platform on AWS
* **docs:** clarify which credential work get, update and list accept
* **docs:** clarify which uploads a plugin pin holds back
* **docs:** note that a plugin scan's reason also covers errored scans

  `content_scan.reason` on an errored scan now says why there is no verdict. It is not a security finding, so code that treats any `reason` as a concern should also check `status`.


### Documentation

* **client:** list the errors that messages.stream can raise

## [2.9.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.8.0...v2.9.0) (2026-11-16)

### Features

* **api:** add source and error codes to the RBAC Role read endpoints
* **api:** add Update Bundle, which sets a Claude Tag Bundle's instructions, and return instructions on Bundle


### Bug Fixes

* **client:** keep a streamed request body from breaking the next request
* **client:** read a response as JSON Lines only for JSON Lines types
* **client:** send an Enumerator request body in full on every attempt
* **client:** send multipart uploads with non-ASCII text, and stop corrupting AWS uploads on older Rubies
* **client:** upload a Tempfile's contents, not "#<File:0x...>"


### Chores

* **api:** deprecate old beta header values

  The API still accepts these values, but a later release removes them from the SDKs. Delete `prompt-caching-2024-07-31`, `pdfs-2024-09-25`, `token-counting-2024-11-01`, `token-efficient-tools-2025-02-19`, `extended-cache-ttl-2025-04-11`, `cache-diagnosis-2026-04-07` and `ce-user-management-2026-07-13` from your requests. `files-api-2025-04-14` and `skills-2025-10-02` select the beta response shapes, so follow the Files API and Skills migration guides before you delete them.

  In C#, the `AnthropicBeta` enum's members have new numbers, so code compiled against an earlier SDK version sends a different beta value, with no error, until you rebuild it.

* **api:** stop sending an old beta header on batch requests

  `beta.messages.batches` no longer sends `message-batches-2024-09-24`, which the API doesn't need. If your client sets a default `anthropic-beta` header, these requests now send it, where in some SDKs the old value replaced it. The API still accepts the old value. If you set it yourself, delete it: a later release removes it from the SDKs.

* **docs:** add an example value for the workspace name
* **docs:** clarify when the auto permission policy denies a tool call
* **docs:** clarify which workspaces an external key can be attached to
* **docs:** recommend multiagent_20261001 over the coordinator type
* **docs:** say when organization_id is required on plugin reads
* **internal:** format hand-written code with scripts/format

## [2.8.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.7.0...v2.8.0) (2026-11-10)

### Features

* **api:** add Claude Tag metrics to the analytics summaries and users reports
* **api:** add reply_mode to Claude Tag Slack channel settings


### Bug Fixes

* **bedrock:** raise `ArgumentError` before sending when the model is empty, `"."` or `".."` before its `;` parameters, such as `";x"` or `"..;x"`, which some servers and proxies read as the empty or dot segment
* **bedrock:** raise `ArgumentError` before sending when the model is empty, `"."` or `".."`, which would send the request to a different URL, and send the model ID's `:` as it is in the request path rather than as `%3A`
* **google-cloud:** percent-encode the project, location and workspace ID in the derived base URL, so a `/` in one no longer adds path segments, and raise `ArgumentError` when one is empty, `"."` or `".."`
* **vertex:** percent-encode the project ID, region and model in the request path, so a `/` in one no longer adds path segments, and raise `ArgumentError` before sending when the project ID or region is `"."` or `".."`
* **vertex:** raise `ArgumentError` before sending when the model is empty, missing or only `;` parameters, such as `";x"`, rather than sending the request to `.../models/:rawPredict`, and when it is `"."` or `".."` followed by `;` parameters, such as `"..;x"`, which some servers and proxies read as the dot segment
* **vertex:** send a `;` in the model as `%3B` in the request path, so a server or proxy that drops `;` and the rest of a path segment no longer drops `:rawPredict` or `:streamRawPredict` with it


### Chores

* **docs:** clarify display_name for RBAC Roles created by Anthropic
* **docs:** clarify plugin delete and skill name conflict descriptions
* **docs:** clarify when to omit user_profile_id on external keys
* **docs:** note that Claude Tag settings accept self-hosted runner pools
* **docs:** update model descriptions

## [2.7.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.6.0...v2.7.0) (2026-11-09)

### Features

* **api:** accept user_profile.program_status_updated on organization webhook endpoints
* **api:** add claude-fable-5-2 and claude-mythos-5-2
* **api:** add parent organization filtering and grouping to the usage and cost reports
* **api:** add the sandbox_egress_restricted error to Admin API write methods
* **api:** add the user_profile.program_status_updated webhook event
* **aws,bedrock:** accept middleware: on the AWS and Bedrock Mantle clients


### Bug Fixes

* **streaming:** keep compaction block fields readable when a delta leaves them null


### Chores

* **api:** remove some error detail types and update descriptions
* **docs:** say when a work heartbeat does not compare its value
* **docs:** update model descriptions

## [2.6.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.5.0...v2.6.0) (2026-11-05)

### Features

* **api:** add error code for ramp limit errors
* **api:** add error codes for External Key validation failures
* **api:** add support for signing organization members out everywhere


### Bug Fixes

* **client:** make to_yaml work when the program has not loaded yaml
* **types:** declare ConfigurationError in the rbi and rbs signatures


### Chores

* **docs:** describe the type and message of API errors
* **internal:** add this repository's review rules
* **internal:** tell contributors when a runtime type check belongs


### Documentation

* **client:** describe the type, message, code and details of API errors
* **client:** list each method's errors without their descriptions

## [2.5.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.4.0...v2.5.0) (2026-11-04)

### Features

* **api:** add error details types and new error type values
* **api:** add ids filter to list workspaces
* **client:** add error classes for HTTP statuses and API error codes, and #api_message, #error_code and #details on APIStatusError
* **foundry:** add Microsoft Foundry client


### Bug Fixes

* **api:** capitalize CMEK in error details type names
* **api:** move some error details types to the resource they describe
* **client:** reject ..;x, .;x and ;x in path parameters


### Chores

* **api:** update example values for pattern-constrained string fields
* **ci:** build the gem
* **docs:** clarify plugin reach values
* **docs:** clarify plugin version description and plugin reach
* **docs:** clarify plugin version description length
* **docs:** clarify some API field descriptions
* **docs:** clarify three error descriptions
* **docs:** clarify which blocks to send back around a fallback block
* **docs:** correct Claude Tag direct message notes in usage reports
* **docs:** reword Dream and RBAC role permission descriptions
* **docs:** update the telemetry destination headers description
* **docs:** use the Claude Platform name in analytics filter docs
* **internal:** accept changelog entry files in the changelog check


### Documentation

* **api:** show each field's own description for `speed`
* clean up escapes and code spans in doc comments

## [2.4.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.3.0...v2.4.0) (2026-11-02)

### Features

* **api:** add GA methods for analytics, spend limits and RBAC
* **api:** add named beta types for unified metrics and RBAC delete responses
* **api:** add shared analytics order and increase request actor types
* **api:** add tool_use_limit_reached_error and compaction_limit_reached_error session error types
* **api:** add types for analytics group_by and spend limit period filters
* **api:** add user_profile_id to External Keys and Workspaces


### Bug Fixes

* **api:** make spend_limit nullable in the spend limit increase request approve response
* **api:** require always-sent analytics fields and drop the unused project product field
* **client:** raise the typed API error, not `TypeError`, when the `error` in an error response is not a hash


### Chores

* **ci:** remove unused build upload steps
* **docs:** clarify the Slack channel id description
* **docs:** clarify what disabling the Compliance API stops
* **docs:** clarify what the capability_access_all role action grants
* **docs:** link Dreams model fields to the supported models section
* **docs:** update example user ID in Admin API examples
* **internal:** add a section for each repository's own review rules

### Documentation

* add a description to the AnthropicBeta type
* correct the error class documented for next_page and fix typos
* **examples:** use current model IDs
* **readme:** point to the docs site for documentation

## [2.3.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.2.0...v2.3.0) (2026-10-23)

### Features

* **api:** add Claude Tag endpoints for Claude Enterprise organizations
* **google-cloud:** add user profiles and send them to the organization endpoint; `user_profiles` calls used to raise `NotImplementedError`


### Bug Fixes

* **bedrock:** `BedrockClient` with an API key takes its region from `AWS_REGION`, then `AWS_DEFAULT_REGION`, when `aws_region` is not passed
* **client:** link the long-request error message to the SDK documentation


### Chores

* **client:** stop sending query params hardcoded in endpoint paths
* **docs:** improve the descriptions of the code execution tool and its encrypted results
* **docs:** reword work queue, skill and external key descriptions
* **docs:** update descriptions of the per-user usage and cost reports
* **internal:** carry endpoint path query params to the request layer
* **internal:** check the repository by owner and public name in workflows
* **internal:** lint against mixing a module into a class from outside
* **internal:** read the beta route qualifier instead of the beta=true query
* **internal:** remove preview build upload from CI
* **internal:** stop expecting the beta query param in tests
* **internal:** test that rbi and sig declare every public method


### Documentation

* **google-cloud:** update the product name
* update the README and the example request

## [2.2.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.1.0...v2.2.0) (2026-10-23)

### Features

* **api:** add support for message threads
* **api:** add usage and cost reports by dimension, mark older reports legacy


### Bug Fixes

* **tools:** a tool runner whose messages are replaced while a reply is handled skips that turn again: no tool runs and the next request sends the new messages as they are
* **tools:** the tool runner takes a frozen `messages` array again when no tool is called
* **tools:** the assistant turn that the tool runner adds to `params[:messages]` can be edited again, and its blocks other than tool calls are typed blocks again


### Chores

* **ci:** update the runner label for internal CI jobs
* **docs:** clarify plugin content scan and validation descriptions
* **docs:** clarify plugin served_version_pinned and updated_at
* **docs:** fix usage and cost report examples and ending_at docs
* **docs:** rate limit model lists vary by organization and workspace

## [2.1.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v2.0.0...v2.1.0) (2026-10-21)

### Features

* **api:** add enforcement status, actions and filter to user profiles


### Chores

* **ci:** update ruby/setup-ruby and run on the latest Ruby 3.2
* **docs:** add enforcement fields to the user profile example

## [2.0.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.82.0...v2.0.0) (2026-10-21)

### ⚠ BREAKING CHANGES

* **api:** add support for new API version 2026-10-21

### Features

* **api:** add a workspace_id filter and the usage_tier scope type to list spend limits
* **api:** add support for new API version 2026-10-21


### Bug Fixes

* **client:** accept webhook header names in any case


### Documentation

* **api:** remove outdated system role note from messages description

## [1.82.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.81.0...v1.82.0) (2026-10-20)

### Features

* **api:** add org webhook endpoints and user profile enforcement events


### Bug Fixes

* **client:** parse date and time fields on list pages


### Chores

* **ci:** run the changelog check on a standard runner

## [1.81.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.80.0...v1.81.0) (2026-10-20)

### Features

* **api:** add data_refreshed_at and has_more to analytics report pages
* **api:** add workspace rate-limit updates to the Admin API
* **api:** make User Profiles generally available
* **client:** yield server-sent events with unrecognized event names
* **google-cloud:** use the v1 endpoints and add the organization endpoint


### Bug Fixes

* **client:** `messages.stream` and `beta.messages.stream` now take the same parameters as `stream_raw`; their Sorbet and RBS signatures take one params hash
* **types:** type the keyword parameters of messages.stream and beta.messages.stream


### Chores

* **ci:** publish gems from a fixed Ubuntu 24.04 runner
* **ci:** set up Ruby 3.2 with a newer setup-ruby in the build and dependency version jobs
* **ci:** skip the changelog check on draft pull requests
* **docs:** add credential expiry descriptions to the Managed Agents API reference
* **docs:** add Messages API request descriptions
* **docs:** correct plugin manifest_version and reach descriptions
* **docs:** improve Managed Agents memory store descriptions
* **docs:** improve Managed Agents vault and credential descriptions
* **tests:** cover per-request timeouts and later union variants
* **tests:** make the tracing tests independent of test order
* **tests:** send events that the stream yields in the tracing test

## [1.80.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.79.0...v1.80.0) (2026-10-15)

### Features

* **api:** add between_tools to thinking types in model capabilities
* **api:** add the speed parameter and usage.speed to Messages
* **api:** return a Console organization's usage-tier spend cap as a read-only spend limit


### Chores

* **ci:** speed up breaking change detection
* **docs:** describe headers on Managed Agents and telemetry endpoints
* **tests:** cover trace context propagation and failing telemetry


### Documentation

* **api:** note that some models need a beta header to use speed

## [1.79.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.78.0...v1.79.0) (2026-10-14)

### Features

* **api:** add execution_identity to Managed Agents agents
* **api:** add organization_type_not_supported error to spend limit lists
* **api:** add telemetry destination test endpoint
* **api:** add telemetry destinations to the Admin API
* **client:** add native support for OpenTelemetry tracing

  If your app registers a global tracer provider, the SDK will create spans with it after upgrading, and they'll be exported with the rest of your traces. Requests will also get trace context headers from the global propagator. To disable, pass `open_telemetry: false` to the client or set `ANTHROPIC_OPEN_TELEMETRY=false`. Learn more in the [documentation](https://platform.claude.com/docs/en/manage-claude/opentelemetry/sdk).


### Bug Fixes

* **api:** rename telemetry destination test response model
* **client:** ignore OpenTelemetry env vars when the option is set
* **client:** keep the discriminator when a union's .new builds a variant
* **streaming:** keep every field of a tool use block when attaching its parsed input
* **streaming:** pass events of an unknown type through the message stream helper untouched
* **tools:** name the toolset on the tool runner's result for a toolset member's call


### Chores

* **docs:** correct prefill, thinking, fallback and model descriptions
* **docs:** document the scope required to assign the managed role
* **docs:** update model examples
* include the license files in the published packages
* **internal:** narrow the tripwire test rule in the contributor guides


### Documentation

* **api:** clarify when custom tool results can be sent
* **api:** say is_enabled is always true for user spend limits

## [1.78.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.77.1...v1.78.0) (2026-10-09)

### Features

* **api:** add types for the Chat and Cowork unified analytics metrics
* **api:** add workflows, multiagent configuration and thread status filtering to Managed Agents

## [1.77.1](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.77.0...v1.77.1) (2026-10-08)

### Bug Fixes

* **client:** raise before sending a request with an empty path parameter


### Chores

* **ci:** check that pull requests update the changelog
* **docs:** note that listing Claude Console spend limits is in early access
* **internal:** simplify the check that refuses "." and ".." path parameters

## 1.77.0 (2026-10-07)

Full Changelog: [v1.76.0...v1.77.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.76.0...v1.77.0)

### Features

* **api:** add claude-haiku-5-5 and typed computer and browser toolset tool calls ([1236cfa](https://github.com/anthropics/anthropic-sdk-ruby/commit/1236cfaec020223e352f4a39e1ad480a9c1673cc))
* **api:** add display_name to RBAC roles and deprecate name ([8b4b105](https://github.com/anthropics/anthropic-sdk-ruby/commit/8b4b105142bce7d88416ffbb9d4c44397ea92030))
* **api:** add include_default parameter to list workspaces ([50b4f86](https://github.com/anthropics/anthropic-sdk-ruby/commit/50b4f86f10742132550c87815445a41df28fc1f9))
* **api:** add lifecycle stage fields and filter to /v1/models ([0540b11](https://github.com/anthropics/anthropic-sdk-ruby/commit/0540b110b334c976531ac08ad656d39dddb37388))
* **api:** add line to model objects ([b505f03](https://github.com/anthropics/anthropic-sdk-ruby/commit/b505f0382cb16955b9dd6970057f37f47f7621a2))
* **api:** add url_sources to the Managed Agents web_fetch tool config ([21ddce2](https://github.com/anthropics/anthropic-sdk-ruby/commit/21ddce2f01c766b3bfc2ca387a94ee1d490b364b))
* **api:** add web search and code execution support to model capabilities ([21ddce2](https://github.com/anthropics/anthropic-sdk-ruby/commit/21ddce2f01c766b3bfc2ca387a94ee1d490b364b))


### Bug Fixes

* **api:** send the beta header by default when listing spend limits ([b8475eb](https://github.com/anthropics/anthropic-sdk-ruby/commit/b8475eb8281b203ed973532661ec7b51ed3cacd5))
* **client:** raise an error when a path parameter is "." or ".." ([21ddce2](https://github.com/anthropics/anthropic-sdk-ruby/commit/21ddce2f01c766b3bfc2ca387a94ee1d490b364b))


### Chores

* **api:** mark the Text Completions API as deprecated ([21ddce2](https://github.com/anthropics/anthropic-sdk-ruby/commit/21ddce2f01c766b3bfc2ca387a94ee1d490b364b))
* **ci:** cache installed gems in the test and lint jobs ([21ddce2](https://github.com/anthropics/anthropic-sdk-ruby/commit/21ddce2f01c766b3bfc2ca387a94ee1d490b364b))
* **docs:** correct example groups in rate limit list description ([0059b95](https://github.com/anthropics/anthropic-sdk-ruby/commit/0059b9525b1616e08f5a9465b6a2b4b44809c361))
* **docs:** correct when usage and cost report data becomes final ([21ddce2](https://github.com/anthropics/anthropic-sdk-ruby/commit/21ddce2f01c766b3bfc2ca387a94ee1d490b364b))
* **docs:** describe a federation rule's target by its type ([21ddce2](https://github.com/anthropics/anthropic-sdk-ruby/commit/21ddce2f01c766b3bfc2ca387a94ee1d490b364b))
* **docs:** fix example IDs in sessions, agents and vault credentials ([21ddce2](https://github.com/anthropics/anthropic-sdk-ruby/commit/21ddce2f01c766b3bfc2ca387a94ee1d490b364b))
* **docs:** update Managed Agents multiagent and thread descriptions ([21ddce2](https://github.com/anthropics/anthropic-sdk-ruby/commit/21ddce2f01c766b3bfc2ca387a94ee1d490b364b))
* **docs:** update the activity summaries endpoint description ([5c31991](https://github.com/anthropics/anthropic-sdk-ruby/commit/5c3199142c9da96d939358bc807a8df6c1a3a17f))
* **docs:** update the description of the Model line field ([c3c9821](https://github.com/anthropics/anthropic-sdk-ruby/commit/c3c982126ce9682e665b8497d17545be4827c55a))
* **internal:** add REVIEW.md with review instructions ([21ddce2](https://github.com/anthropics/anthropic-sdk-ruby/commit/21ddce2f01c766b3bfc2ca387a94ee1d490b364b))
* **tests:** fix a race in the thread interrupt test ([21ddce2](https://github.com/anthropics/anthropic-sdk-ruby/commit/21ddce2f01c766b3bfc2ca387a94ee1d490b364b))
* **tests:** run tests skipped for a query param bug that is now fixed ([498e601](https://github.com/anthropics/anthropic-sdk-ruby/commit/498e601c601993d71975c2328743bb61115a1249))
* **tests:** run tests that an older mock server could not serve ([d32d008](https://github.com/anthropics/anthropic-sdk-ruby/commit/d32d00846cd77028d9a32a9843054c73379ca190))
* **tests:** run the tests skipped for incomplete example responses ([b75200d](https://github.com/anthropics/anthropic-sdk-ruby/commit/b75200d21681d55881eb79e4e27dae12ea75faac))


### Documentation

* **api:** state the agent tools limit as 256 ([6371b8c](https://github.com/anthropics/anthropic-sdk-ruby/commit/6371b8c1365bbad0411474372234b951df65abad))

## 1.76.0 (2026-09-30)

Full Changelog: [v1.75.0...v1.76.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.75.0...v1.76.0)

### Features

* **api:** add list spend limits endpoint ([06d65a0](https://github.com/anthropics/anthropic-sdk-ruby/commit/06d65a06b8217f2149717059ff4b2290174fee1a))


### Bug Fixes

* **client:** let the client timeout apply to messages.create and the streaming methods ([#249](https://github.com/anthropics/anthropic-sdk-ruby/issues/249)) ([78e491d](https://github.com/anthropics/anthropic-sdk-ruby/commit/78e491d8c231f6e5b0ab1c190a6078b038ebb470))
* **client:** treat a timeout the caller passed as set even when it equals the default ([#282](https://github.com/anthropics/anthropic-sdk-ruby/issues/282)) ([8484c29](https://github.com/anthropics/anthropic-sdk-ruby/commit/8484c29736916b55eb35c53e0138700f26734051))


### Chores

* **api:** mark Claude Sonnet 4.5 as deprecated (end-of-life November 30, 2026) ([f7277ac](https://github.com/anthropics/anthropic-sdk-ruby/commit/f7277ac8bdfd66841ed3c8ba77fb6d9c98ada3d6))

## 1.75.0 (2026-09-30)

Full Changelog: [v1.74.0...v1.75.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.74.0...v1.75.0)

### Features

* **api:** add a refusal stop reason and stop_details to Managed Agents session idle events ([a5587ce](https://github.com/anthropics/anthropic-sdk-ruby/commit/a5587ceb0b14fb7935066765062ac5c952c8c5a4))
* **api:** add Claude Enterprise analytics, spend limits, and RBAC groups and roles to the Admin API ([a9d2688](https://github.com/anthropics/anthropic-sdk-ruby/commit/a9d2688be21ec6e92d05a1a789fd14db82e802e4))
* **api:** add per-user usage and cost reports to the Admin API analytics ([eee8b24](https://github.com/anthropics/anthropic-sdk-ruby/commit/eee8b2456ce492f6defe0c3167842892db58b2d6))
* **api:** add Plugins and Plugin Marketplaces to the Admin API ([0f337ed](https://github.com/anthropics/anthropic-sdk-ruby/commit/0f337edfc7c1c2eb6458edf3d71957099d9df1e5))
* **api:** add repository error types to Managed Agents session errors ([a20b377](https://github.com/anthropics/anthropic-sdk-ruby/commit/a20b3775dfb3d54c2ba06237cb252cb8d3bf10e2))
* **api:** allow removing a plugin's org-wide installation setting ([3abdc63](https://github.com/anthropics/anthropic-sdk-ruby/commit/3abdc639c68a517ce3d2562edf369c288c4b4d3d))
* **api:** MCP tunnels beta: add read-only `transport` object to Tunnel and return the one-time relay `token` in the create response ([96baeba](https://github.com/anthropics/anthropic-sdk-ruby/commit/96baebad52edd7025cc280247c285574a1390cf3))
* **api:** Organization API endpoints are now GA ([82192cb](https://github.com/anthropics/anthropic-sdk-ruby/commit/82192cbd9bc41a89e73873d0bfa59452035540ff))


### Bug Fixes

* **api:** make memory store description, metadata, archived_at required ([7cc1024](https://github.com/anthropics/anthropic-sdk-ruby/commit/7cc1024dc7994dd747b8b6d42f4e3beca41952a4))
* **api:** type admin plugin preference and marketplace fields as enums ([735f79c](https://github.com/anthropics/anthropic-sdk-ruby/commit/735f79c3be5f9a38530aeaaa289518eab42e91ca))
* **client:** respect a client-level timeout instead of the per-method default ([20c7d65](https://github.com/anthropics/anthropic-sdk-ruby/commit/20c7d659ff96a752985df2f800c1449c1a90f5e5))
* **pagination:** auto-paging continues past an empty page while next_page is set ([e2817b4](https://github.com/anthropics/anthropic-sdk-ruby/commit/e2817b4ea1165ed808359e4007f7d16a4e53f75d))


### Chores

* **api:** update MCP Tunnels types and descriptions ([9091ecf](https://github.com/anthropics/anthropic-sdk-ruby/commit/9091ecf0aab16ba3dac3c7418e350a9f087adcd2))
* **docs:** remove placeholder enum descriptions ([489541b](https://github.com/anthropics/anthropic-sdk-ruby/commit/489541b6efa8d9a422cdee2a1a24922691c0a6fe))


### Documentation

* **examples:** stop reading session events on any idle that needs no action ([#278](https://github.com/anthropics/anthropic-sdk-ruby/issues/278)) ([5143cfd](https://github.com/anthropics/anthropic-sdk-ruby/commit/5143cfdd19a0905e69bf3c9de2c97f39dd5b32bf))

## 1.74.0 (2026-09-28)

Full Changelog: [v1.73.0...v1.74.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.73.0...v1.74.0)

### Features

* **api:** add between_tools thinking type ([9b24118](https://github.com/anthropics/anthropic-sdk-ruby/commit/9b24118fb51616ba540d461db518dac5daf12f4b))
* **api:** add claude-sonnet-5-5 ([d4c258e](https://github.com/anthropics/anthropic-sdk-ruby/commit/d4c258e340ccb9b459f5de72c6dbbd0e0c4ad049))
* **api:** add include_inherited and source to workspace rate limits ([fb110e9](https://github.com/anthropics/anthropic-sdk-ruby/commit/fb110e9a38e7f60e12079a7b88db302c3c767182))
* **api:** add typed event type values to the Managed Agents events list filter ([38ead1d](https://github.com/anthropics/anthropic-sdk-ruby/commit/38ead1d22356559e0f16149f6208930f6f5342c8))
* **api:** cache diagnostics GA — diagnostics on Message / MessageCreateParams ([0bee370](https://github.com/anthropics/anthropic-sdk-ruby/commit/0bee370f64c82f51dbd8ed3d4fc03bfa7c8ad9d1))


### Bug Fixes

* **client:** keep base URL path for `request` paths starting with `/` ([2e70130](https://github.com/anthropics/anthropic-sdk-ruby/commit/2e70130a8b68e250fbdd7574ada78581c8f48cd5))
* **client:** send no placeholder filename for unnamed file uploads ([d870615](https://github.com/anthropics/anthropic-sdk-ruby/commit/d870615ecb13e85cb190a1982ceb92856b7b0726))
* **helpers:** degrade between_tools thinking to disabled on fallback hops ([#276](https://github.com/anthropics/anthropic-sdk-ruby/issues/276)) ([00fa84e](https://github.com/anthropics/anthropic-sdk-ruby/commit/00fa84e4063124357e7e16cbb5242086ddf1f108))
* **messages:** add the diagnostics parameter to sig and def ([#272](https://github.com/anthropics/anthropic-sdk-ruby/issues/272)) ([ec8e144](https://github.com/anthropics/anthropic-sdk-ruby/commit/ec8e144410c4e59114e1d6ad74edd436113ed7ef))


### Chores

* **api:** deprecate the betas param on GA models and completions methods ([d5426bc](https://github.com/anthropics/anthropic-sdk-ruby/commit/d5426bc99a1504957ae6f7c1b5703c88aa3c6c93))
* **ci:** run CI on larger runners ([07801fb](https://github.com/anthropics/anthropic-sdk-ruby/commit/07801fbdf64e515bc502e41d953689cf714860dd))
* **docs:** clarify that stream: true returns the raw event stream ([30fd670](https://github.com/anthropics/anthropic-sdk-ruby/commit/30fd670fb5d63fc98842e728b0694435b0ecc684))
* **docs:** make Managed Agents actor descriptions resource-neutral ([b1d2865](https://github.com/anthropics/anthropic-sdk-ruby/commit/b1d2865d7acbaf7d26e0053740550213ae66377b))
* **docs:** restore the research-preview notice on the Dream type ([7f1a792](https://github.com/anthropics/anthropic-sdk-ruby/commit/7f1a7924d4c43bb185892c5873f6f2335759ae32))
* **tools:** remove client-side compaction control ([#271](https://github.com/anthropics/anthropic-sdk-ruby/issues/271)) ([bdfa3ad](https://github.com/anthropics/anthropic-sdk-ruby/commit/bdfa3ad52df49e4de76fc68d490870eea7464cc0))


### Documentation

* **api:** prefer each field's own description over its shared type's ([e5b841b](https://github.com/anthropics/anthropic-sdk-ruby/commit/e5b841bbd6bda136fa47c052cd943e9025515692))

## 1.73.0 (2026-09-22)

Full Changelog: [v1.72.0...v1.73.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.72.0...v1.73.0)

### Features

* **api:** add support for claude-opus-5-5, inline tool definitions and MCP tool-list pinning (beta) ([b68ad25](https://github.com/anthropics/anthropic-sdk-ruby/commit/b68ad25d7e21c929b0a2309ba5c8ecc48f09fcfa))
* **tools:** add compact_before_next_turn() to the tool runner ([#258](https://github.com/anthropics/anthropic-sdk-ruby/issues/258)) ([adccb26](https://github.com/anthropics/anthropic-sdk-ruby/commit/adccb26c933e2057794f903e41308d65108ecaff))


### Bug Fixes

* **api:** share one evaluated_permission enum across Managed Agents events ([5cea62a](https://github.com/anthropics/anthropic-sdk-ruby/commit/5cea62a855bec9f4cc991b2309b6934b9db987bf))
* **tools:** add_tools takes effect straight away ([#269](https://github.com/anthropics/anthropic-sdk-ruby/issues/269)) ([289bfad](https://github.com/anthropics/anthropic-sdk-ruby/commit/289bfad23d1d26d0b86006f9aca7a624f8a86ce6))
* **tools:** leave reply-only params off the tool runner's compaction request ([#267](https://github.com/anthropics/anthropic-sdk-ruby/issues/267)) ([5a1d7d2](https://github.com/anthropics/anthropic-sdk-ruby/commit/5a1d7d2352e7e4f65c312219c7a5695187ea2926))


### Chores

* **ci:** give the lint and breaking-change detection jobs more time ([59fc172](https://github.com/anthropics/anthropic-sdk-ruby/commit/59fc172c0f462de5743e947b6ec3c4708a5aac58))
* **docs:** add descriptions to the Dreams API reference ([cfc7239](https://github.com/anthropics/anthropic-sdk-ruby/commit/cfc7239c607941094a470586342ed77cee41d75c))
* **docs:** add descriptions to the User Profiles API reference ([cfc7239](https://github.com/anthropics/anthropic-sdk-ruby/commit/cfc7239c607941094a470586342ed77cee41d75c))
* **docs:** add memory store descriptions to the Managed Agents API reference ([cfc7239](https://github.com/anthropics/anthropic-sdk-ruby/commit/cfc7239c607941094a470586342ed77cee41d75c))
* **docs:** improve descriptions in the Dreams API reference ([54a81a7](https://github.com/anthropics/anthropic-sdk-ruby/commit/54a81a7c9f7fce043fafb342014144bf2a1bf050))
* **docs:** simplify the session thread agent type description ([23d1d44](https://github.com/anthropics/anthropic-sdk-ruby/commit/23d1d4418dcf305366c48f144756071f173f909b))
* **docs:** update diagnostics field descriptions on beta messages ([678a792](https://github.com/anthropics/anthropic-sdk-ruby/commit/678a7923359f8de6be74cffd9bbd1123df5e2cb9))
* **internal:** let the typecheck task use every core, up to 16 ([f0ac300](https://github.com/anthropics/anthropic-sdk-ruby/commit/f0ac30052d083a8bf95c66a7c98a80985649c70d))


### Documentation

* add path and header parameter descriptions ([d458058](https://github.com/anthropics/anthropic-sdk-ruby/commit/d458058bfe901b540f5b346af63926d344c253dd))

## 1.72.0 (2026-09-18)

Full Changelog: [v1.71.0...v1.72.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.71.0...v1.72.0)

### Features

* **api:** add group with display_name to rate limits, deprecate group_type ([8155b1d](https://github.com/anthropics/anthropic-sdk-ruby/commit/8155b1d0d17408a7ca0b04e774d5ff087d9aa438))
* **ruby:** accept the discriminator enum in union .new signatures ([f31077a](https://github.com/anthropics/anthropic-sdk-ruby/commit/f31077a956e382b5453fbde900b8f03641bd8cbb))


### Bug Fixes

* **bedrock:** skip typeless chunks and raise on event-stream error frames ([#254](https://github.com/anthropics/anthropic-sdk-ruby/issues/254)) ([ae8f6e2](https://github.com/anthropics/anthropic-sdk-ruby/commit/ae8f6e2296396528ff52249f3049fffb3b176434))


### Chores

* **docs:** add descriptions for enum values and path parameters ([929b51e](https://github.com/anthropics/anthropic-sdk-ruby/commit/929b51ebe061ef833b593f03b912c08a021be7ca))
* **docs:** clarify the compaction tool_changes and tool change descriptions ([4bc6c5f](https://github.com/anthropics/anthropic-sdk-ruby/commit/4bc6c5f7c0c8cf4a98277ee74ca04c9a46ef2864))
* **internal:** update CLAUDE.md branch guidance ([#261](https://github.com/anthropics/anthropic-sdk-ruby/issues/261)) ([1931e53](https://github.com/anthropics/anthropic-sdk-ruby/commit/1931e537da142e3b6f33aa6ea2781c8f8659375c))

## 1.71.0 (2026-09-15)

Full Changelog: [v1.70.0...v1.71.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.70.0...v1.71.0)

### Features

* **api:** add auto mode tool permissions for Managed Agents ([8145b1f](https://github.com/anthropics/anthropic-sdk-ruby/commit/8145b1fce049b1fe98feefad2c41ccbd911ad892))
* **api:** add compaction parameter and signed compaction blocks (beta) ([68baa7f](https://github.com/anthropics/anthropic-sdk-ruby/commit/68baa7f15aaad3e919adf9afbb4d94a421bf3d34))
* **api:** add enum types for workspace data-residency geo fields ([389726b](https://github.com/anthropics/anthropic-sdk-ruby/commit/389726beec073e24a676456506e675f88912bd90))
* **api:** add thinking_mismatch_allowed entries to input_transformations (beta) ([509b7ce](https://github.com/anthropics/anthropic-sdk-ruby/commit/509b7cebde87b9cf071d549a142789bcb2b11a85))
* **api:** add url_sources to the web fetch tool ([0a787a2](https://github.com/anthropics/anthropic-sdk-ruby/commit/0a787a28e314f48c0de64d80ac66212997ec2a35))
* **api:** add workspace_id parameter to user profiles methods ([f0ad83c](https://github.com/anthropics/anthropic-sdk-ruby/commit/f0ad83ccc3e07e1cd15d55509fe3d0162946eecf))
* **client:** add a `proxy` client option ([9f39c26](https://github.com/anthropics/anthropic-sdk-ruby/commit/9f39c26cbac6bb52a3fe52f47dba522ff588a3ab))


### Bug Fixes

* **api:** mark usage iteration model as nullable ([167854a](https://github.com/anthropics/anthropic-sdk-ruby/commit/167854a6801249f8aa5f0d16512dcc531c68e9e5))
* **api:** use one input transformation type for message and delta event ([7807c32](https://github.com/anthropics/anthropic-sdk-ruby/commit/7807c32042d64c130d81a9f879e30a8c744ea4fc))
* **client:** ignore invalid Retry-After values and validate maxRetries ([8145b1f](https://github.com/anthropics/anthropic-sdk-ruby/commit/8145b1fce049b1fe98feefad2c41ccbd911ad892))
* **client:** retry connection errors in the async client and stop blocking in the coroutine retry loop ([8145b1f](https://github.com/anthropics/anthropic-sdk-ruby/commit/8145b1fce049b1fe98feefad2c41ccbd911ad892))
* **client:** stop union fields raising a conversion error after an earlier variant failed to match ([9f39c26](https://github.com/anthropics/anthropic-sdk-ruby/commit/9f39c26cbac6bb52a3fe52f47dba522ff588a3ab))
* **client:** use exponential retry backoff and fall back to it for non-positive Retry-After values ([9f39c26](https://github.com/anthropics/anthropic-sdk-ruby/commit/9f39c26cbac6bb52a3fe52f47dba522ff588a3ab))
* **client:** use the default backoff when Retry-After is out of range ([bdf00db](https://github.com/anthropics/anthropic-sdk-ruby/commit/bdf00db3626682338ff98c9fb3b2359faecd9460))
* coerce union values to their most specific variant ([c8240de](https://github.com/anthropics/anthropic-sdk-ruby/commit/c8240de05c210c74a31c42ae0063c69fc465d08a))


### Chores

* **client:** decode proxy credentials without the cgi library ([9023815](https://github.com/anthropics/anthropic-sdk-ruby/commit/90238157521df7ba4c0aa460c3ed51fd4453a179))
* **deps:** remove cgi dependency ([#233](https://github.com/anthropics/anthropic-sdk-ruby/issues/233)) ([02a81dd](https://github.com/anthropics/anthropic-sdk-ruby/commit/02a81dd6c7d93e3e3a00675b409fa95d258626b5))
* **docs:** clarify that session_thread_id on tool use events is informational ([5356110](https://github.com/anthropics/anthropic-sdk-ruby/commit/53561106e4a21cd464a9441b719310d97a2ea6b0))
* **docs:** correct the compaction beta's parameter descriptions ([edf62b3](https://github.com/anthropics/anthropic-sdk-ruby/commit/edf62b365844022b648310732ea3ac78c2b21aaf))
* **internal:** reorder union variants in type listings ([9f39c26](https://github.com/anthropics/anthropic-sdk-ruby/commit/9f39c26cbac6bb52a3fe52f47dba522ff588a3ab))
* **internal:** set the gem license from the generator config ([9f39c26](https://github.com/anthropics/anthropic-sdk-ruby/commit/9f39c26cbac6bb52a3fe52f47dba522ff588a3ab))
* **tests:** stop the mock server without failing a passing test run ([46d47b0](https://github.com/anthropics/anthropic-sdk-ruby/commit/46d47b094d0467c2a534d633b66b8c9fd1121843))


### Documentation

* **api:** clarify usage.iterations entry typing under server-side fallback ([82136a5](https://github.com/anthropics/anthropic-sdk-ruby/commit/82136a54d292f0919b5f6713bbc3153b7b766a72))
* **api:** fix typo in temperature deprecation message ([7605285](https://github.com/anthropics/anthropic-sdk-ruby/commit/76052855d56e41189c5bc5654aa96863d5ae5307))
* stop documenting unions with their first variant's description ([a24a371](https://github.com/anthropics/anthropic-sdk-ruby/commit/a24a37104e5ac949ba1fdef8643e083f7c7d314e))

## 1.70.0 (2026-09-10)

Full Changelog: [v1.69.0...v1.70.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.69.0...v1.70.0)

### Features

* **api:** add auto mode tool permissions for Managed Agents ([701e04e](https://github.com/anthropics/anthropic-sdk-ruby/commit/701e04e901f83c69c16adb2e8a01a6131fa3cbae))
* **api:** add content_too_large web_fetch tool error code ([549aa74](https://github.com/anthropics/anthropic-sdk-ruby/commit/549aa748e91d951a73fadd9df5292ed6552538b8))
* **api:** add the user-profiles-2026-09-04 beta value and external_user_details to user profiles ([2fe372b](https://github.com/anthropics/anthropic-sdk-ruby/commit/2fe372b7c6595a1ab05729c03fb702aaa745285e))
* **api:** support mounting public GitHub repositories without an authorization_token in Managed Agents sessions ([b139c7f](https://github.com/anthropics/anthropic-sdk-ruby/commit/b139c7fd4483c76fd6d4abcee38f8bdc6b840923))


### Chores

* **client:** clean up the unused idempotency request option ([ba199a6](https://github.com/anthropics/anthropic-sdk-ruby/commit/ba199a6ff19ef8accb0abccc021eca12a65ebb30))
* **client:** keep the idempotency_key request option as a deprecated no-op ([#240](https://github.com/anthropics/anthropic-sdk-ruby/issues/240)) ([3d4ef46](https://github.com/anthropics/anthropic-sdk-ruby/commit/3d4ef46e2ce17cb5f56a522f928ccae526fce341))
* **docs:** correct the environment scope field description ([26d3ca3](https://github.com/anthropics/anthropic-sdk-ruby/commit/26d3ca3d191d2beba46571c3eb979016b257ee6e))
* **internal:** restore package version ([485111e](https://github.com/anthropics/anthropic-sdk-ruby/commit/485111e6bb59301dd53f7cfd55ec2d3c0add6509))
* **internal:** run rubocop without per-CPU workers when formatting ([4ab6095](https://github.com/anthropics/anthropic-sdk-ruby/commit/4ab6095c81f5d1e53da4cbe799295fd094c4cdc2))
* **internal:** stop stamping the package version into generated files ([d485203](https://github.com/anthropics/anthropic-sdk-ruby/commit/d4852032656ee4f3cf623274bbd55fe8b3b95514))

## 1.69.0 (2026-09-04)

Full Changelog: [v1.68.0...v1.69.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.68.0...v1.69.0)

### Features

* **api:** add Claude Tag category and user breakdowns to usage reports ([cc15700](https://github.com/anthropics/anthropic-sdk-ruby/commit/cc1570048782b77cdb93cf3317aeb0a12ddb4fc5))
* **api:** add workspace_id request option for multi-workspace credentials ([c95705a](https://github.com/anthropics/anthropic-sdk-ruby/commit/c95705a68ae97bde8af8bacd87d4a3d8efb40720))
* **api:** raise Managed Agents vault refresh token limit to 8192 chars ([569c276](https://github.com/anthropics/anthropic-sdk-ruby/commit/569c276861ebe4fd6bdf533bf52d3a506c7a47a4))
* **client:** keep vault credential secrets out of Terraform state with write-only arguments ([0469660](https://github.com/anthropics/anthropic-sdk-ruby/commit/04696601b8d58d965489bf7fa2217a2953c9711e))


### Bug Fixes

* **api:** remove response text block maxLength constraint ([be7488c](https://github.com/anthropics/anthropic-sdk-ruby/commit/be7488c31744d2aeb0b2b2a6f7154c1ef38a92f9))
* **client:** include non-JSON error response bodies in API errors ([64a98a3](https://github.com/anthropics/anthropic-sdk-ruby/commit/64a98a37277ad0416420032a34f5f5932da7b90d))
* **client:** raise a clear error when an httpx object is passed instead of an httpx2 one ([ce5e74a](https://github.com/anthropics/anthropic-sdk-ruby/commit/ce5e74a77250c8bb721e6d2c69f2d5214ca1ebe6))


### Performance Improvements

* resolve C# names faster ([02c5599](https://github.com/anthropics/anthropic-sdk-ruby/commit/02c5599d316cd253e27a69780f336adc676c7e4c))


### Chores

* **api:** accept anthropic-version on Claude Enterprise admin endpoints ([aa174d8](https://github.com/anthropics/anthropic-sdk-ruby/commit/aa174d849ecf2a78ca0f2d84875dc11c4da76323))
* **api:** declare specific error statuses instead of a generic 4XX response ([c75216f](https://github.com/anthropics/anthropic-sdk-ruby/commit/c75216fea1737a1df86a488c3f9e21a967763e61))
* **api:** update authentication parameters on spend limit create and delete ([037c03e](https://github.com/anthropics/anthropic-sdk-ruby/commit/037c03ee363b9d8df53103cea86a05ae384148f9))
* **docs:** fix broken session link in memory version descriptions ([06a19e8](https://github.com/anthropics/anthropic-sdk-ruby/commit/06a19e86fe25ece7715dbfcd710b9013a54133b4))
* **examples:** refresh platform model IDs ([#223](https://github.com/anthropics/anthropic-sdk-ruby/issues/223)) ([c9f7210](https://github.com/anthropics/anthropic-sdk-ruby/commit/c9f721068cc19136fc3d5a39573d45309d99a839))
* **internal:** fix spec repo README link and drop its mock script ([0469660](https://github.com/anthropics/anthropic-sdk-ruby/commit/04696601b8d58d965489bf7fa2217a2953c9711e))
* **internal:** read formatter versions from one place ([c95705a](https://github.com/anthropics/anthropic-sdk-ruby/commit/c95705a68ae97bde8af8bacd87d4a3d8efb40720))
* **internal:** update CODEOWNERS ([92d7e40](https://github.com/anthropics/anthropic-sdk-ruby/commit/92d7e40ca4d5663ad3f9d45d4ceaf6d8824c6eda))
* **internal:** update CODEOWNERS ([0469660](https://github.com/anthropics/anthropic-sdk-ruby/commit/04696601b8d58d965489bf7fa2217a2953c9711e))
* **tests:** reword the skip reason on the path-level query param tests ([de9aa69](https://github.com/anthropics/anthropic-sdk-ruby/commit/de9aa691c618c8cafe70e75705429f593d762af1))
* **tests:** structured output streaming test ([#238](https://github.com/anthropics/anthropic-sdk-ruby/issues/238)) ([739619f](https://github.com/anthropics/anthropic-sdk-ruby/commit/739619f6e228e44b9793cb06384c7adf108b4fad))


### Documentation

* **api:** add HTTP reference for the remaining Admin API endpoints ([ce5e74a](https://github.com/anthropics/anthropic-sdk-ruby/commit/ce5e74a77250c8bb721e6d2c69f2d5214ca1ebe6))

## 1.68.0 (2026-09-01)

Full Changelog: [v1.67.0...v1.68.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.67.0...v1.68.0)

### Features

* **api:** add external_user_onboarded_at to user profiles ([c3d7807](https://github.com/anthropics/anthropic-sdk-ruby/commit/c3d78070359ab01391ec7c2e394ca88ab132f5e1))
* **api:** add support for claude-fable-5-1 and claude-mythos-5-1 ([de42ce6](https://github.com/anthropics/anthropic-sdk-ruby/commit/de42ce6930c2b9ebd28e4f02c4c67182f9468f83))
* **api:** add support for organization compliance settings in the Admin API ([3e7aedf](https://github.com/anthropics/anthropic-sdk-ruby/commit/3e7aedf3650f7b866a4c2c84bf886bb89181fbfc))
* **api:** support pagination on organization rate limit list endpoints ([c3d7807](https://github.com/anthropics/anthropic-sdk-ruby/commit/c3d78070359ab01391ec7c2e394ca88ab132f5e1))
* **user_profiles:** sort the user profile list by name with order_by=name ([4a84a93](https://github.com/anthropics/anthropic-sdk-ruby/commit/4a84a934d9c94b28fa4dc95e91288eda5c11e0b9))


### Bug Fixes

* **api:** mark the beta header required on Admin API Tunnel operations ([9fa2c88](https://github.com/anthropics/anthropic-sdk-ruby/commit/9fa2c887f939ef20e227160fa09b1bbae0f8e099))
* **api:** remove unsupported allowed_callers from the toolset entries ([cda00aa](https://github.com/anthropics/anthropic-sdk-ruby/commit/cda00aad4543f76eb94d5f92412d0f96cfff0046))
* **client:** resolve custom request paths against the base URL correctly ([032ea6d](https://github.com/anthropics/anthropic-sdk-ruby/commit/032ea6d34c0b60036f2607ce5ed4c933db2c3a85))
* **client:** send the file's base name when wrapping an opened file in FilePart ([a768bac](https://github.com/anthropics/anthropic-sdk-ruby/commit/a768bacfa2d6a9c57dee2103d5c96d79d6501e52))


### Chores

* **api:** remove unreleased thinking prefix_mismatched_behavior param ([8712e2b](https://github.com/anthropics/anthropic-sdk-ruby/commit/8712e2b22fc4bcdbda9ff9b7fb27d75fabfa8997))
* **api:** remove user profile relationship in favor of access_type ([8712e2b](https://github.com/anthropics/anthropic-sdk-ruby/commit/8712e2b22fc4bcdbda9ff9b7fb27d75fabfa8997))
* **ci:** keep the build + gem artifact upload job under stlc ([2aa054d](https://github.com/anthropics/anthropic-sdk-ruby/commit/2aa054daeb9027e8d5d5818050b4ce238c65e2fa))
* **docs:** clarify disallowed characters in memory paths ([a3be29e](https://github.com/anthropics/anthropic-sdk-ruby/commit/a3be29e12d8492bbcf93f0a9f7b6e16c01136418))
* **internal:** add browser-stubbed internal/node module and lint rule for Node built-in imports ([c3d7807](https://github.com/anthropics/anthropic-sdk-ruby/commit/c3d78070359ab01391ec7c2e394ca88ab132f5e1))
* **internal:** add CLAUDE.md contributor notes ([#172](https://github.com/anthropics/anthropic-sdk-ruby/issues/172)) ([eb09f00](https://github.com/anthropics/anthropic-sdk-ruby/commit/eb09f009e76d0da3cef56ee0c9d58d0caee7b3e4))
* **internal:** pin JAVA_HOME for detekt-rules tests and relax UnusedPrivateProperty for tests/examples ([c3d7807](https://github.com/anthropics/anthropic-sdk-ruby/commit/c3d78070359ab01391ec7c2e394ca88ab132f5e1))
* **internal:** read the request id shown in Terraform error diagnostics from the response header ([c3d7807](https://github.com/anthropics/anthropic-sdk-ruby/commit/c3d78070359ab01391ec7c2e394ca88ab132f5e1))
* **internal:** remove discriminator support from PropertyInfo ([3e7aedf](https://github.com/anthropics/anthropic-sdk-ruby/commit/3e7aedf3650f7b866a4c2c84bf886bb89181fbfc))
* **internal:** remove duplicated platforms from Gemfile.lock ([06b06d3](https://github.com/anthropics/anthropic-sdk-ruby/commit/06b06d3082923adce2ee5617426096e0ef7e1a2b))


### Documentation

* **api:** backtick identifiers in managed-agents API descriptions ([49e29df](https://github.com/anthropics/anthropic-sdk-ruby/commit/49e29df7b9f0cecd1f5b3f93a1b3e24ff7824952))
* **api:** describe external_key_id and compartment_id behavior on Claude Platform on AWS ([88498ab](https://github.com/anthropics/anthropic-sdk-ruby/commit/88498ab6dd2d08f9f79d1dcb59bfa312de303a81))
* **changelog:** detail the beta files/skills GA-shape change ([#231](https://github.com/anthropics/anthropic-sdk-ruby/issues/231)) ([ce58f9f](https://github.com/anthropics/anthropic-sdk-ruby/commit/ce58f9fab8eb1ebe7e42151b62a0a55bf8bbeda5))

## 1.67.0 (2026-08-27)

Full Changelog: [v1.66.0...v1.67.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.66.0...v1.67.0)

### Features

* **api:** beta files/skills namespaces use GA shapes; drop dated beta header pins ([8c60f7a](https://github.com/anthropics/anthropic-sdk-ruby/commit/8c60f7ab13ee7a1c6fc1423a7a2b63d469048589))

  The beta Files and Skills resources (`client.beta.files`, `client.beta.skills`) no longer send the `files-api-2025-04-14` / `skills-2025-10-02` headers and return the same shapes as `client.files` / `client.skills` (with `Beta`-prefixed model class names under `Anthropic::Beta`). Requests that still send those headers on raw HTTP keep receiving the beta shapes.

  Changes in the beta resources:
  - `client.beta.skills.delete(skill_id)` now deletes a Skill together with all of its versions (previously refused while any version existed). It returns `Anthropic::Beta::BetaDeletedSkill` (was `Anthropic::Models::Beta::SkillDeleteResponse`).
  - Beta Messages class `Anthropic::Beta::BetaSkill` (container skill reference with `skill_id`, `type`, `version`) is renamed `Anthropic::Beta::BetaContainerSkill`. `Anthropic::Beta::BetaSkill` now names the Skill object returned by `client.beta.skills.create` / `retrieve` / `list` (replacing `SkillCreateResponse` / `SkillRetrieveResponse` / `SkillListResponse`), and skill versions are `Anthropic::Beta::Skills::BetaSkillVersion` / `BetaDeletedSkillVersion` (replacing `Version*Response`).
  - `client.beta.files.list` returns an `Anthropic::Internal::PageCursor` (with `data` / `next_page_`) and paginates with `page:` / `ids:` (was an `Anthropic::Internal::Page` with `data`, `has_more`, `first_id`, `last_id` and `before_id:` / `after_id:`); `auto_paging_each` is unchanged. `BetaSkill` uses `display_name` (was `display_title`, also the `create` keyword) and `latest_version_id` (was `latest_version`), and `BetaSkillVersion` is addressed by its `skver_…` `id` (the Unix-timestamp `version` attribute is gone).

  Migration guides: [Migrate from `files-api-2025-04-14`](https://platform.claude.com/docs/en/build-with-claude/files#migrate-from-files-api-2025-04-14) · [Migrate from `skills-2025-10-02`](https://platform.claude.com/docs/en/build-with-claude/skills-guide#migrate-from-skills-2025-10-02)


### Bug Fixes

* **client:** follow the request direction and honor has_more when paginating ([8e5690f](https://github.com/anthropics/anthropic-sdk-ruby/commit/8e5690f643a523b4f2821105fd58cb176e5b2031))
* **webhooks:** require headers to be passed to `unwrap()` ([8b88482](https://github.com/anthropics/anthropic-sdk-ruby/commit/8b8848270ef0f6231a23a06c6df68d3c2014dc49))


### Documentation

* **api:** clarify pagination on the organization rate-limit list endpoints ([fd6a5ad](https://github.com/anthropics/anthropic-sdk-ruby/commit/fd6a5adaa8867bf902e043fb47d8babd313a1a61))

## 1.66.0 (2026-08-26)

Full Changelog: [v1.65.0...v1.66.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.65.0...v1.66.0)

### Features

* **api:** add `updates` thinking display mode (beta) ([c63a752](https://github.com/anthropics/anthropic-sdk-ruby/commit/c63a7526f9bf1e82f7c81a99ac9aace6dc49a1c5))
* **api:** add discriminator enums to discriminated union modules ([4dc36fc](https://github.com/anthropics/anthropic-sdk-ruby/commit/4dc36fc60278b38875d7406f9ed74cece9be84e0))
* **api:** add missing anthropic-beta values ([1783179](https://github.com/anthropics/anthropic-sdk-ruby/commit/1783179f94168d049ae6e7e6084c4f0a159000df))
* **api:** add support for Organization API endpoints ([1e697c1](https://github.com/anthropics/anthropic-sdk-ruby/commit/1e697c1a14c8054294620e122264394021839ed5))


### Bug Fixes

* **client:** let ANTHROPIC_BASE_URL override profile base_url ([#211](https://github.com/anthropics/anthropic-sdk-ruby/issues/211)) ([b7e64eb](https://github.com/anthropics/anthropic-sdk-ruby/commit/b7e64eb8e908190fd4a70ddab9318d45d168478b))
* **tools:** keep the tool runner going on pause_turn ([#159](https://github.com/anthropics/anthropic-sdk-ruby/issues/159)) ([b330183](https://github.com/anthropics/anthropic-sdk-ruby/commit/b330183663300983df0fcfc22f5f97d9c3f6d43e))


### Chores

* **docs:** clarify skill version `latest` support and memory version retention ([749bc53](https://github.com/anthropics/anthropic-sdk-ruby/commit/749bc53f60a60d3aa3742237aaad031afe25a2e4))
* **internal:** cancel superseded CI runs ([7000bba](https://github.com/anthropics/anthropic-sdk-ruby/commit/7000bba83dc4cbb5cdc7133ac2db1db340012664))
* **internal:** codegen related update ([3580ebf](https://github.com/anthropics/anthropic-sdk-ruby/commit/3580ebf2e26bdf7362088a09a0ed095aee5425f9))


### Documentation

* **api:** clarify session thread agent and usage.iterations compaction descriptions (beta) ([55daef7](https://github.com/anthropics/anthropic-sdk-ruby/commit/55daef73ec02d8efbf133c789e243c1adf781924))
* **client:** add missing deprecation message ([331c37e](https://github.com/anthropics/anthropic-sdk-ruby/commit/331c37e66f4826ff09a937b0ee71edc8bfefdccb))
* **examples:** use adaptive thinking in thinking examples ([d03824d](https://github.com/anthropics/anthropic-sdk-ruby/commit/d03824dd23c05d13817c85bf978e039f249e30a9))

## 1.65.0 (2026-08-19)

Full Changelog: [v1.64.0...v1.65.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.64.0...v1.65.0)

### Features

* **api:** managed agents web search config and self hosted sandbox memory ([c7a8dac](https://github.com/anthropics/anthropic-sdk-ruby/commit/c7a8dac314c1b05ef5e01d632f4d0a8c0b467e38))

## 1.64.0 (2026-08-19)

Full Changelog: [v1.63.0...v1.64.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.63.0...v1.64.0)

### Features

* **api:** Files and Skills APIs are now GA; add computer use and browser use toolsets ([6878cd5](https://github.com/anthropics/anthropic-sdk-ruby/commit/6878cd5099c99f5dc8e600ec71a40b9194d384d7))

## 1.63.0 (2026-08-18)

Full Changelog: [v1.62.0...v1.63.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.62.0...v1.63.0)

### Features

* **api:** additions to files and memory stores ([f4baf57](https://github.com/anthropics/anthropic-sdk-ruby/commit/f4baf57eaf96b098ec63c895c84c701294583240))
* **api:** updates to skill, files, and user profiles ([ba0844b](https://github.com/anthropics/anthropic-sdk-ruby/commit/ba0844b290a2036cba7c0a79e500497d48096c5f))
* **tools:** add `tool_options` to `BaseTool` (strict, cache_control, …) ([#161](https://github.com/anthropics/anthropic-sdk-ruby/issues/161)) ([df278f9](https://github.com/anthropics/anthropic-sdk-ruby/commit/df278f9170ce5ff130433602b18470248dcfa3f4))


### Bug Fixes

* **api:** remove unsupported mid_conv_system content block ([687a6da](https://github.com/anthropics/anthropic-sdk-ruby/commit/687a6da56fe9cb85753f6a819d7978580bed61c9))
* **aws,google_cloud:** adopt the default-credentials hook in the AWS and Google Cloud clients ([#170](https://github.com/anthropics/anthropic-sdk-ruby/issues/170)) ([169fea9](https://github.com/anthropics/anthropic-sdk-ruby/commit/169fea9f5ef8d0798bc0e795e0579eae367939e2))
* **client:** never fall back to the first-party base URL when default credentials are disabled ([#193](https://github.com/anthropics/anthropic-sdk-ruby/issues/193)) ([b6e9f56](https://github.com/anthropics/anthropic-sdk-ruby/commit/b6e9f562c2872dc5f3ca3a4d6c4025e0e75397d1))
* **tool-runner:** forward the server-assigned container on follow-up requests ([#189](https://github.com/anthropics/anthropic-sdk-ruby/issues/189)) ([891ac9b](https://github.com/anthropics/anthropic-sdk-ruby/commit/891ac9b8f12234bfe6938086937505e27175df46))
* **tool-runner:** replay unknown tool_use input verbatim ([#173](https://github.com/anthropics/anthropic-sdk-ruby/issues/173)) ([566a881](https://github.com/anthropics/anthropic-sdk-ruby/commit/566a8817fbe8aad5a25b4111021e39d20451ef03))
* **tool-runner:** stop on refusal instead of executing tools ([#174](https://github.com/anthropics/anthropic-sdk-ruby/issues/174)) ([4b8d2e4](https://github.com/anthropics/anthropic-sdk-ruby/commit/4b8d2e43265d31b55eb9a6f0d3241b62fa510b2d))


### Chores

* **internal:** remove leftover prism references ([5a416d3](https://github.com/anthropics/anthropic-sdk-ruby/commit/5a416d3f2c784d697a8f9fbc99f5620102ea0c84))

## 1.62.0 (2026-08-13)

Full Changelog: [v1.61.0...v1.62.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.61.0...v1.62.0)

### Features

* **api:** add output_behavior to dream creation (create a new memory store or update the input store in place) ([836125f](https://github.com/anthropics/anthropic-sdk-ruby/commit/836125f10cee42677d814fa7bb85f693914c6af9))


### Bug Fixes

* **bedrock:** adopt the default-credentials hook in place of the direct base-client bind ([#145](https://github.com/anthropics/anthropic-sdk-ruby/issues/145)) ([e082f28](https://github.com/anthropics/anthropic-sdk-ruby/commit/e082f280846cd00bda4f89b9fb6ad50b4a4a5feb))
* **client:** accumulate streamed input for server tool use blocks ([#162](https://github.com/anthropics/anthropic-sdk-ruby/issues/162)) ([75382d8](https://github.com/anthropics/anthropic-sdk-ruby/commit/75382d81ebb6b3bedad92749f26e4625d8203097))
* **client:** add models ([055b440](https://github.com/anthropics/anthropic-sdk-ruby/commit/055b440aa315cf644b08ede51a19f448fab00cbf))
* **internal:** don't resolve lazy field types when hashing a model class ([#155](https://github.com/anthropics/anthropic-sdk-ruby/issues/155)) ([0a2c06f](https://github.com/anthropics/anthropic-sdk-ruby/commit/0a2c06fcbdb345d751ae0850cac70177cb232d53))
* **streaming:** apply all message_delta fields when accumulating streamed messages ([#160](https://github.com/anthropics/anthropic-sdk-ruby/issues/160)) ([e537ae2](https://github.com/anthropics/anthropic-sdk-ruby/commit/e537ae23ac5c5701b47812e9062db9c3bd9f29da))
* **vertex:** don't resolve the shared config store during client init ([#142](https://github.com/anthropics/anthropic-sdk-ruby/issues/142)) ([4108bd4](https://github.com/anthropics/anthropic-sdk-ruby/commit/4108bd4aa3fd3517b51971fdd25f15351bd8f5be))


### Documentation

* **api:** clarify that user profile name is optional for resold profiles ([e68fd57](https://github.com/anthropics/anthropic-sdk-ruby/commit/e68fd57357fed4964666d84d011b38873abff02d))
* **client:** move truncated-docs note below the description in YARD doc blocks ([3db8b94](https://github.com/anthropics/anthropic-sdk-ruby/commit/3db8b9489cd2adb207edbb0165ea11fbacc19db4))
* fix Symbol typo in RDoc comments ([#163](https://github.com/anthropics/anthropic-sdk-ruby/issues/163)) ([1102732](https://github.com/anthropics/anthropic-sdk-ruby/commit/1102732847ffc02eef9d2c69e233f5e6f56787d8))

## 1.61.0 (2026-08-07)

Full Changelog: [v1.60.0...v1.61.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.60.0...v1.61.0)

### Features

* **api:** add support for session budgets, advisor tool, pinned inference location and skills auto-loading from GitHub ([3d294f2](https://github.com/anthropics/anthropic-sdk-ruby/commit/3d294f276ed76868fd62159a72e3bbfeca69c0a9))

## 1.60.0 (2026-08-06)

Full Changelog: [v1.59.0...v1.60.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.59.0...v1.60.0)

### Features

* **api:** add `mid-conversation-tool-changes-2026-07-01` beta ([f52232a](https://github.com/anthropics/anthropic-sdk-ruby/commit/f52232a5ed81f9911d0481b41b2bbe44456c421b))


### Bug Fixes

* **client:** declare `base64` gemspec dependency so `require` works under Bundler on Ruby 3.4+ ([468dd7d](https://github.com/anthropics/anthropic-sdk-ruby/commit/468dd7d5fcd5ba973825968c5f6dd6529b586201))
* **deps:** constrain gemspec runtime dependencies to their current major ([#141](https://github.com/anthropics/anthropic-sdk-ruby/issues/141)) ([b0e644c](https://github.com/anthropics/anthropic-sdk-ruby/commit/b0e644ceac00a7f9b43632345fa99c86717b7cca))
* **internal:** preserve coerce state strictness in discriminated union fast path ([b30146f](https://github.com/anthropics/anthropic-sdk-ruby/commit/b30146f91e58ba71a751685ea3264ee757a7cc77))


### Chores

* **api:** remove retired Claude Opus 4.1 models ([b7b2043](https://github.com/anthropics/anthropic-sdk-ruby/commit/b7b2043b8bdf38271a6269771c1869b96fb66d82))
* **deps:** bump 6 CVE-flagged dev/test gems to CVE-clean versions ([#146](https://github.com/anthropics/anthropic-sdk-ruby/issues/146)) ([ae3a617](https://github.com/anthropics/anthropic-sdk-ruby/commit/ae3a61750cede1c854e15047c411241b82ede8de))
* **docs:** small updates to descriptions ([b8dc207](https://github.com/anthropics/anthropic-sdk-ruby/commit/b8dc207c909f48c7b276cef6da79e99404e1b6c7))
* **docs:** updates to a few documentation strings ([b83066a](https://github.com/anthropics/anthropic-sdk-ruby/commit/b83066acd84f805bdf475883d1b3e3029f421103))

## 1.59.0 (2026-07-24)

Full Changelog: [v1.58.0...v1.59.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.58.0...v1.59.0)

### Features

* **api:** add claude-opus-5 model ([56d4632](https://github.com/anthropics/anthropic-sdk-ruby/commit/56d46324125672b08af378289727211500c73ae0))
* **api:** add tool addition/removal blocks and tool_change events ([56d4632](https://github.com/anthropics/anthropic-sdk-ruby/commit/56d46324125672b08af378289727211500c73ae0))
* **api:** expand client-side fallback credit token types and add server-side fallbacks default option ([56d4632](https://github.com/anthropics/anthropic-sdk-ruby/commit/56d46324125672b08af378289727211500c73ae0))


### Chores

* **internal:** codegen related update ([4db7e95](https://github.com/anthropics/anthropic-sdk-ruby/commit/4db7e9578d2919891461cfca07303789a966d4d8))

## 1.58.0 (2026-07-23)

Full Changelog: [v1.57.0...v1.58.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.57.0...v1.58.0)

### Features

* **api:** add new stop reason 'model_context_window_exceeded' ([09a69dd](https://github.com/anthropics/anthropic-sdk-ruby/commit/09a69dd429905e10d3f18abe80a12f26082907b2))

## 1.57.0 (2026-07-22)

Full Changelog: [v1.56.1...v1.57.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.56.1...v1.57.0)

### Features

* **api:** add support for Managed Agents model effort, initial session events, and threads delta streaming ([1aab784](https://github.com/anthropics/anthropic-sdk-ruby/commit/1aab784f0a935a727eb5e513ed3f59555017e31d))

## 1.56.1 (2026-07-21)

Full Changelog: [v1.56.0...v1.56.1](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.56.0...v1.56.1)

### Bug Fixes

* **internal:** encode Time query params as RFC 3339 ([#133](https://github.com/anthropics/anthropic-sdk-ruby/issues/133)) ([47d18e9](https://github.com/anthropics/anthropic-sdk-ruby/commit/47d18e91defcd8fba90ea98790c5e3981dfa607e))


### Chores

* **api:** add support for new refusal category ([318ae5f](https://github.com/anthropics/anthropic-sdk-ruby/commit/318ae5f9a349aa9e33c20b8032f808b133553532))
* **client:** docs updates ([d2c06e7](https://github.com/anthropics/anthropic-sdk-ruby/commit/d2c06e73bec2832215bc2769143f61a68794a388))
* **docs:** small updates ([fbc6e77](https://github.com/anthropics/anthropic-sdk-ruby/commit/fbc6e775736217cacf11429aca6212ffa0f13c8b))
* **docs:** small updates ([32597cd](https://github.com/anthropics/anthropic-sdk-ruby/commit/32597cdf5094a3f8561c64fadb62c97c1eeb9e64))
* **internal:** codegen related update ([2116b5a](https://github.com/anthropics/anthropic-sdk-ruby/commit/2116b5aeb4dc01bcdb8548826c61f6e2a350a6a0))

## 1.56.0 (2026-07-16)

Full Changelog: [v1.55.0...v1.56.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.55.0...v1.56.0)

### Features

* **api:** add support for dreaming ([6277ed9](https://github.com/anthropics/anthropic-sdk-ruby/commit/6277ed90a84e5b0b6574de7301b5f95470627fcc))
* **api:** add support for MCP Tunnels ([4ecd4ba](https://github.com/anthropics/anthropic-sdk-ruby/commit/4ecd4ba4ebda2a08eeac2635668753ef7ee968b5))
* **helpers:** add session delta accumulator for agent.message previews ([#83](https://github.com/anthropics/anthropic-sdk-ruby/issues/83)) ([01616a4](https://github.com/anthropics/anthropic-sdk-ruby/commit/01616a41bdfe88e9397fad901e0198b6a7c02c7b))


### Bug Fixes

* **streaming:** decode tool_use input when the content block stops ([#109](https://github.com/anthropics/anthropic-sdk-ruby/issues/109)) ([800277b](https://github.com/anthropics/anthropic-sdk-ruby/commit/800277b6e9f46a50533e696d192a6d23eddc920d))


### Chores

* **docs:** small updates to field descriptions ([0d7bf61](https://github.com/anthropics/anthropic-sdk-ruby/commit/0d7bf611ef0a96aba1c3604476f48d6da7b5bc1d))
* **docs:** updates to descriptions and examples ([ea6bfd7](https://github.com/anthropics/anthropic-sdk-ruby/commit/ea6bfd74e293c62f6ca919387dc60154af959bbd))

## 1.55.0 (2026-07-02)

Full Changelog: [v1.54.1...v1.55.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.54.1...v1.55.0)

### Features

* **api:** add agent-memory-2026-07-22 beta header ([c3e9511](https://github.com/anthropics/anthropic-sdk-ruby/commit/c3e9511391e1976a580484e31d6dd2818afecc07))

## 1.54.1 (2026-07-01)

Full Changelog: [v1.54.0...v1.54.1](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.54.0...v1.54.1)

### Chores

* **api:** remove some nonfunctional types from the SDKs ([5373b7c](https://github.com/anthropics/anthropic-sdk-ruby/commit/5373b7c4d649eaa65ce3c282d31bef94018ec967))

## 1.54.0 (2026-07-01)

Full Changelog: [v1.53.0...v1.54.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.53.0...v1.54.0)

### Features

* **client:** add client-side fallbacks middleware for API providers that do not support server-side fallbacks ([#35](https://github.com/anthropics/anthropic-sdk-ruby/issues/35)) ([880a6b9](https://github.com/anthropics/anthropic-sdk-ruby/commit/880a6b9ec0482540da338cc3afb6fdb82eca887f))

## 1.53.0 (2026-06-30)

Full Changelog: [v1.52.0...v1.53.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.52.0...v1.53.0)

### Features

* **api:** add support for Managed Agents event delta streaming, agent overrides, reverse pagination, vault credential injection scoping, and agent and deployment webhook events ([63a3495](https://github.com/anthropics/anthropic-sdk-ruby/commit/63a34958f5254ced7e2c4277b129484f86c6462d))

## 1.52.0 (2026-06-30)

Full Changelog: [v1.51.0...v1.52.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.51.0...v1.52.0)

### Features

* **api:** add support for claude-sonnet-5 ([2d275bb](https://github.com/anthropics/anthropic-sdk-ruby/commit/2d275bb65db881384f4fb23891b5fb3dfb258590))

## 1.51.0 (2026-06-29)

Full Changelog: [v1.50.0...v1.51.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.50.0...v1.51.0)

### Features

* **api:** add support for 20260318 web fetch and support tools ([bb82831](https://github.com/anthropics/anthropic-sdk-ruby/commit/bb828319b6d9b5965f45c1988c6a182c234abba7))


### Bug Fixes

* **client:** merge anthropic-beta header across sources instead of overwriting ([#60](https://github.com/anthropics/anthropic-sdk-ruby/issues/60)) ([fe31ce8](https://github.com/anthropics/anthropic-sdk-ruby/commit/fe31ce853146173fcd00872b1d6dc4db50bbe23c))


### Chores

* **api:** accept user profile ID's when counting tokens ([b5f48bb](https://github.com/anthropics/anthropic-sdk-ruby/commit/b5f48bb2236f17f0c8bca19b2722c78e40acc671))
* **docs:** updates to descriptions and example values ([e8c63fe](https://github.com/anthropics/anthropic-sdk-ruby/commit/e8c63fee97b136259b6f193fbe856886266096a6))

## 1.50.0 (2026-06-24)

Full Changelog: [v1.49.0...v1.50.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.49.0...v1.50.0)

### Features

* **client:** add support for system.message streaming events ([2333173](https://github.com/anthropics/anthropic-sdk-ruby/commit/23331737588b1942dfda599a04ccb23109824f80))
* **helpers:** single source for x-stainless-helper + tag the BetaToolRunner ([#36](https://github.com/anthropics/anthropic-sdk-ruby/issues/36)) ([95124e5](https://github.com/anthropics/anthropic-sdk-ruby/commit/95124e582c1f413b5dd05f4cc5dafecfe87b6666))


### Chores

* **api:** add support for new refusal category ([9b5050f](https://github.com/anthropics/anthropic-sdk-ruby/commit/9b5050f677532d60ee8b47e08c62b3e59aacdc7b))
* **api:** add support for sending User Profile ID in request headers ([4a263e8](https://github.com/anthropics/anthropic-sdk-ruby/commit/4a263e8b43096c92533701eb4423c2abc21e3408))

## 1.49.0 (2026-06-18)

Full Changelog: [v1.48.2...v1.49.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.48.2...v1.49.0)

### Features

* **api:** add support for new code_execution_20260120 tool ([9e4d388](https://github.com/anthropics/anthropic-sdk-ruby/commit/9e4d388649bb020e66ebac13ae4ad90450a3f293))
* **client:** add HTTP middleware ([#30](https://github.com/anthropics/anthropic-sdk-ruby/issues/30)) ([e6c7245](https://github.com/anthropics/anthropic-sdk-ruby/commit/e6c7245b1539a08d7ec5ad103f0ee291c2bbcb52))


### Bug Fixes

* **bedrock:** decode AWS event-stream framing on streaming responses ([2f8d31c](https://github.com/anthropics/anthropic-sdk-ruby/commit/2f8d31cff8ea7119b6271e926c83733bf8297106))

## 1.48.2 (2026-06-15)

Full Changelog: [v1.48.1...v1.48.2](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.48.1...v1.48.2)

### Chores

* **api:** remove retired models from API and SDKs ([c429fe1](https://github.com/anthropics/anthropic-sdk-ruby/commit/c429fe1911b96e2d93ab554387b7e47dc16b32dc))

## 1.48.1 (2026-06-09)

Full Changelog: [v1.48.0...v1.48.1](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.48.0...v1.48.1)

### Bug Fixes

* **api:** add `frontier_llm` refusal category ([5fb7044](https://github.com/anthropics/anthropic-sdk-ruby/commit/5fb704475d5296d37065cec77a18867f2ccdee16))

## 1.48.0 (2026-06-09)

Full Changelog: [v1.47.0...v1.48.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.47.0...v1.48.0)

### Features

* **api:** add support for Managed Agents deployments and environment variable credentials ([fcf62cf](https://github.com/anthropics/anthropic-sdk-ruby/commit/fcf62cfeb16456f8341b3ebb3c4fe06a2903b9e3))

## 1.47.0 (2026-06-09)

Full Changelog: [v1.46.0...v1.47.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.46.0...v1.47.0)

### Features

* **api:** add support for claude-mythos-5 and claude-fable-5, with support for server-side fallbacks on refusal ([41e21c3](https://github.com/anthropics/anthropic-sdk-ruby/commit/41e21c3a17ba4d5b930e50701ffc395844fb1dd9))

## 1.46.0 (2026-06-06)

Full Changelog: [v1.45.0...v1.46.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.45.0...v1.46.0)

### Features

* **api:** small updates to Managed Agents types ([7edca7a](https://github.com/anthropics/anthropic-sdk-ruby/commit/7edca7a42f521b53085fef8360dcda9bad974748))

## 1.45.0 (2026-06-05)

Full Changelog: [v1.44.0...v1.45.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.44.0...v1.45.0)

### Features

* **api:** mark Claude Opus 4.1 as deprecated ([ccc292f](https://github.com/anthropics/anthropic-sdk-ruby/commit/ccc292f10ffb2c825f5b34c8372e7d6803ebc83d))


### Bug Fixes

* **streaming:** carry encrypted_content through beta compaction accumulator ([#938](https://github.com/anthropics/anthropic-sdk-ruby/issues/938)) ([6bd298f](https://github.com/anthropics/anthropic-sdk-ruby/commit/6bd298fa4421192fdc74ee99462d94ec01a514d3))
* **streaming:** carry stop_details and full usage through message_delta ([#940](https://github.com/anthropics/anthropic-sdk-ruby/issues/940)) ([ef4d2ea](https://github.com/anthropics/anthropic-sdk-ruby/commit/ef4d2ea31c0e566d7ad387419ba7d6144bf06861))


### Chores

* **internal:** codegen related update ([296d6a4](https://github.com/anthropics/anthropic-sdk-ruby/commit/296d6a47ec96c36cf7a924bd74aa752d2d2ff125))
* **internal:** fix artifact url ([a97bd1e](https://github.com/anthropics/anthropic-sdk-ruby/commit/a97bd1e6fa5094057d2967d1b0573eec6602e026))
* **internal:** fix branch names ([16564d3](https://github.com/anthropics/anthropic-sdk-ruby/commit/16564d3806d4cb70000fe374c6ccf399e8903ba8))
* **internal:** update staging repo ([3f6005b](https://github.com/anthropics/anthropic-sdk-ruby/commit/3f6005b00242d66f711c31a4e51973576745aaee))


### Documentation

* point security reports to Anthropic's HackerOne program ([#6](https://github.com/anthropics/anthropic-sdk-ruby/issues/6)) ([2d0f2af](https://github.com/anthropics/anthropic-sdk-ruby/commit/2d0f2af04956b58976aaf783b6ce24a4271c15ab))

## 1.44.0 (2026-05-28)

Full Changelog: [v1.43.0...v1.44.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.43.0...v1.44.0)

### Features

* **api:** Add support for claude-opus-4-8, mid-conversation system blocks, and usage.output_tokens_details ([6e361e7](https://github.com/anthropics/anthropic-sdk-ruby/commit/6e361e7ef1fc3bcbcb2b5bfa2a08bccd6a68ba72))


### Bug Fixes

* **internal:** preserve path-qualified multipart filenames ([#937](https://github.com/anthropics/anthropic-sdk-ruby/issues/937)) ([000e793](https://github.com/anthropics/anthropic-sdk-ruby/commit/000e793062309ee421111866f1bd56d0384277f3))


### Documentation

* replace literal newlines ([e698364](https://github.com/anthropics/anthropic-sdk-ruby/commit/e698364084ebde9398a3c8e4c969e5922e778658))

## 1.43.0 (2026-05-21)

Full Changelog: [v1.42.0...v1.43.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.42.0...v1.43.0)

### Features

* **api:** Add support for thinking-token-count beta for estimated tokens in thinking block deltas when streaming ([9cd8a67](https://github.com/anthropics/anthropic-sdk-ruby/commit/9cd8a67e5a4382a72c2e417de9be587be9237353))

## 1.42.0 (2026-05-19)

Full Changelog: [v1.41.0...v1.42.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.41.0...v1.42.0)

### Features

* **client:** Add support for self-hosted sandboxes in CMA with sandbox helpers ([27813ed](https://github.com/anthropics/anthropic-sdk-ruby/commit/27813ed45134e075b0d1f180d00407c54c34dbe1))

## 1.41.0 (2026-05-13)

Full Changelog: [v1.40.0...v1.41.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.40.0...v1.41.0)

### Features

* **api:** Add BetaManagedAgentsSearchResultBlock types ([1432542](https://github.com/anthropics/anthropic-sdk-ruby/commit/1432542b303269f23d35e5b6891518a32b5fa934))
* **api:** Add support for cache diagnostics beta ([7ada493](https://github.com/anthropics/anthropic-sdk-ruby/commit/7ada4935e83b955b2f0b19e2940bc7dc3d336bc1))
* **mcp:** add mcp helpers ([#934](https://github.com/anthropics/anthropic-sdk-ruby/issues/934)) ([de5b608](https://github.com/anthropics/anthropic-sdk-ruby/commit/de5b60875486a62534fb95ca13153819c601af92))


### Bug Fixes

* avoid gzip buffering during streaming on non-beta messages ([#936](https://github.com/anthropics/anthropic-sdk-ruby/issues/936)) ([8b7f779](https://github.com/anthropics/anthropic-sdk-ruby/commit/8b7f779bd9bdfc7693de679832531c32c215909a))
* **client:** elide content type header on requests without body ([c58745a](https://github.com/anthropics/anthropic-sdk-ruby/commit/c58745aea5725531ba89aac2d64b3914232833c2))
* handle syntax updates for ruby 4's PRISM parser ([#189](https://github.com/anthropics/anthropic-sdk-ruby/issues/189)) ([772dd65](https://github.com/anthropics/anthropic-sdk-ruby/commit/772dd65733bfd2869f846b6a9734776ed87ee7d6))


### Chores

* **api:** spec updates ([0e85c3f](https://github.com/anthropics/anthropic-sdk-ruby/commit/0e85c3f8064dd1951ef00c06ac9a709f7067eb70))

## 1.40.0 (2026-05-11)

Full Changelog: [v1.39.0...v1.40.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.39.0...v1.40.0)

### Features

* **aws:** Add AWS client for Claude Platform on AWS ([3c24797](https://github.com/anthropics/anthropic-sdk-ruby/commit/3c2479737666f61f1096b07c30412fffdfabe133))


### Bug Fixes

* **aws,bedrock:** materialize streamed request body before SigV4 signing ([#927](https://github.com/anthropics/anthropic-sdk-ruby/issues/927)) ([5b6d9d4](https://github.com/anthropics/anthropic-sdk-ruby/commit/5b6d9d4bfcb2a9e3fcc14a5683f6e25a205791a2))

## 1.39.0 (2026-05-06)

Full Changelog: [v1.38.0...v1.39.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.38.0...v1.39.0)

### Features

* **api:** add support for Managed Agents multiagents and outcomes, webhooks, vault validation ([21230ec](https://github.com/anthropics/anthropic-sdk-ruby/commit/21230ecd2fd7dac66600f984c7e34383cf122d7a))
* **client:** add aws sso config resolution ([#887](https://github.com/anthropics/anthropic-sdk-ruby/issues/887)) ([4a0476a](https://github.com/anthropics/anthropic-sdk-ruby/commit/4a0476ada4e1549965971fce3272a7a9dee8faaa))


### Bug Fixes

* **api:** Adjust webhook configuration ([e587f17](https://github.com/anthropics/anthropic-sdk-ruby/commit/e587f17eae68e656586f73a9a880e4f9ab8b94fe))

## 1.38.0 (2026-05-05)

Full Changelog: [v1.37.0...v1.38.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.37.0...v1.38.0)

### Features

* **client:** allow targeting a workspace for OIDC federation token exchange ([85f4668](https://github.com/anthropics/anthropic-sdk-ruby/commit/85f46687b798714bed259e6b78e07bc4df114046))

## 1.37.0 (2026-05-04)

Full Changelog: [v1.36.0...v1.37.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.36.0...v1.37.0)

### Features

* **api:** improve Managed Agents APIs ([34caf5b](https://github.com/anthropics/anthropic-sdk-ruby/commit/34caf5b0994bc818a7ee835832624853cc0a2abe))
* **client:** add Workload Identity Federation, interactive OAuth, and auth profiles ([4d394a4](https://github.com/anthropics/anthropic-sdk-ruby/commit/4d394a419f6219cf46ca459083510c89f44041a7))
* support setting headers via env ([08e8b38](https://github.com/anthropics/anthropic-sdk-ruby/commit/08e8b382e8795ebb008daea6769550374952b301))

## 1.36.0 (2026-04-23)

Full Changelog: [v1.35.0...v1.36.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.35.0...v1.36.0)

### Features

* **api:** CMA Memory public beta ([9fafd1a](https://github.com/anthropics/anthropic-sdk-ruby/commit/9fafd1abe16d0398c6e59be0717a9ef9cb014347))


### Bug Fixes

* **api:** fix errors in api spec ([074fa8d](https://github.com/anthropics/anthropic-sdk-ruby/commit/074fa8dac4cdebc8eababcac95ca4fe9dc7970d3))
* **api:** restore missing features ([4496fac](https://github.com/anthropics/anthropic-sdk-ruby/commit/4496facb8130e48340a2c4107d3aaf412b5cf4eb))
* avoid gzip buffering during streaming ([307c594](https://github.com/anthropics/anthropic-sdk-ruby/commit/307c5944e27dd3eab5aa3c6f6e7ed02ca5b7cece))


### Chores

* **internal:** more robust bootstrap script ([e8f157e](https://github.com/anthropics/anthropic-sdk-ruby/commit/e8f157e44e664c036c0b81584eee8919d55eb6db))
* **tests:** bump steady to v0.22.1 ([7f079ce](https://github.com/anthropics/anthropic-sdk-ruby/commit/7f079cee1a662245ce67c12b1b7790832dd931ad))

## 1.35.0 (2026-04-16)

Full Changelog: [v1.34.0...v1.35.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.34.0...v1.35.0)

### Features

* **api:** add claude-opus-4-7, token budgets and user_profiles ([026649a](https://github.com/anthropics/anthropic-sdk-ruby/commit/026649ae9a26108258ef8de6532eb02e429e87d9))


### Chores

* **ci:** remove release-doctor workflow ([0947aca](https://github.com/anthropics/anthropic-sdk-ruby/commit/0947acaf0af66d9918f6a6faea03ab8f129932af))

## 1.34.0 (2026-04-14)

Full Changelog: [v1.33.1...v1.34.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.33.1...v1.34.0)

### Features

* **api:** mark Sonnet and Opus 4 as deprecated ([287e6c4](https://github.com/anthropics/anthropic-sdk-ruby/commit/287e6c471b24ef580260224675dddd08218dcd68))
* **bedrock:** use auth header for mantle client ([#894](https://github.com/anthropics/anthropic-sdk-ruby/issues/894)) ([2ac3bba](https://github.com/anthropics/anthropic-sdk-ruby/commit/2ac3bbaa1a20f7af1069aa1ff4bcc2b3ef7123c6))

## 1.33.1 (2026-04-13)

Full Changelog: [v1.33.0...v1.33.1](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.33.0...v1.33.1)

### Bug Fixes

* **streaming:** add missing events ([cf312ed](https://github.com/anthropics/anthropic-sdk-ruby/commit/cf312edbafca255394ba7d446827fcd28cbbdb77))


### Documentation

* update examples ([05d1ab6](https://github.com/anthropics/anthropic-sdk-ruby/commit/05d1ab635b860db6eaa4179f3be98fb052800acd))

## 1.33.0 (2026-04-10)

Full Changelog: [v1.32.0...v1.33.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.32.0...v1.33.0)

### Features

* vertex eu region ([#897](https://github.com/anthropics/anthropic-sdk-ruby/issues/897)) ([11191ce](https://github.com/anthropics/anthropic-sdk-ruby/commit/11191ced086daff14ee7b352ac075db8a2c565cc))


### Documentation

* improve examples ([8405e94](https://github.com/anthropics/anthropic-sdk-ruby/commit/8405e9439ed806224f03b196e772d5046a6bd379))

## 1.32.0 (2026-04-09)

Full Changelog: [v1.31.0...v1.32.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.31.0...v1.32.0)

### Features

* **api:** Add beta advisor tool ([f749344](https://github.com/anthropics/anthropic-sdk-ruby/commit/f749344e0f74c02b3e58d6fcd403313615bc98a3))


### Bug Fixes

* multipart encoding for file arrays ([e6aae8b](https://github.com/anthropics/anthropic-sdk-ruby/commit/e6aae8b5e223e0dd2f72590c0c654a4fa629dcb1))

## 1.31.0 (2026-04-08)

Full Changelog: [v1.30.0...v1.31.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.30.0...v1.31.0)

### Features

* **api:** add support for Claude Managed Agents ([29ea039](https://github.com/anthropics/anthropic-sdk-ruby/commit/29ea03965f33fb0ed07472f7f061c70357f2c8f5))

## 1.30.0 (2026-04-07)

Full Changelog: [v1.29.0...v1.30.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.29.0...v1.30.0)

### Features

* **bedrock:** Create Bedrock Mantle client ([#874](https://github.com/anthropics/anthropic-sdk-ruby/issues/874)) ([627135f](https://github.com/anthropics/anthropic-sdk-ruby/commit/627135fbcf4fd02ed1370c3d209be7c23736f3d8))

## 1.29.0 (2026-04-07)

Full Changelog: [v1.28.0...v1.29.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.28.0...v1.29.0)

### Features

* **api:** Add support for claude-mythos-preview ([3f81797](https://github.com/anthropics/anthropic-sdk-ruby/commit/3f81797e418480fecb7034e7001690cddf97e1e3))

## 1.28.0 (2026-04-03)

Full Changelog: [v1.27.0...v1.28.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.27.0...v1.28.0)

### Features

* **vertex:** add support for US multi-region endpoint ([8b7426b](https://github.com/anthropics/anthropic-sdk-ruby/commit/8b7426b41652238c06e83ba03ec6caa87c41b5fd))


### Chores

* **client:** deprecate client-side compaction helpers ([f9dd745](https://github.com/anthropics/anthropic-sdk-ruby/commit/f9dd7457ecee0a7f6fb86dd5f2f13e742d7edb9b))

## 1.27.0 (2026-04-01)

Full Changelog: [v1.26.0...v1.27.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.26.0...v1.27.0)

### Features

* **api:** add structured stop_details to message responses ([5e636fd](https://github.com/anthropics/anthropic-sdk-ruby/commit/5e636fd9ce945bd52f92d99e21e6bb8b9c212238))
* bedrock api key auth ([#880](https://github.com/anthropics/anthropic-sdk-ruby/issues/880)) ([93f9b87](https://github.com/anthropics/anthropic-sdk-ruby/commit/93f9b870184a3519270cacec10ceeaa85e9f548c))


### Bug Fixes

* align path encoding with RFC 3986 section 3.3 ([280f489](https://github.com/anthropics/anthropic-sdk-ruby/commit/280f4894bb96af3890cb142df1e6bd0fae53fbcd))


### Chores

* **internal:** client updates ([151043a](https://github.com/anthropics/anthropic-sdk-ruby/commit/151043a45a4f332fb176038799f499be358db44a))

## 1.26.0 (2026-03-31)

Full Changelog: [v1.25.0...v1.26.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.25.0...v1.26.0)

### Features

* add .type field to APIStatusError for uniform error identification ([#847](https://github.com/anthropics/anthropic-sdk-ruby/issues/847)) ([4c57783](https://github.com/anthropics/anthropic-sdk-ruby/commit/4c577837697516dc339100fe52be915afe544102))


### Bug Fixes

* **internal:** correct multipart form field name encoding ([0fed236](https://github.com/anthropics/anthropic-sdk-ruby/commit/0fed236eabd481a034739c6f7abab75bc3a875c2))
* variable name typo ([550b1ed](https://github.com/anthropics/anthropic-sdk-ruby/commit/550b1ed8af220d6749040c44f608b0b6b8910aaf))


### Chores

* **ci:** run builds on CI even if only spec metadata changed ([8faa86f](https://github.com/anthropics/anthropic-sdk-ruby/commit/8faa86f76c7fbc80082ac07768e14af831566f62))
* **ci:** skip lint on metadata-only changes ([16064d4](https://github.com/anthropics/anthropic-sdk-ruby/commit/16064d40c434ba29c0943c6dd0402c0b58fcbb3d))
* **ci:** support opting out of skipping builds on metadata-only commits ([e184024](https://github.com/anthropics/anthropic-sdk-ruby/commit/e18402452192c17170a6933ab0bb060a7e0ba073))
* **internal:** update gitignore ([5f3d363](https://github.com/anthropics/anthropic-sdk-ruby/commit/5f3d363e741a966fa6ec3e04ed675eab27aedd77))
* **tests:** bump steady to v0.19.4 ([4a17d4d](https://github.com/anthropics/anthropic-sdk-ruby/commit/4a17d4deff2d696f78c9c503f99dcbd9c7146153))
* **tests:** bump steady to v0.19.5 ([a4bcfd7](https://github.com/anthropics/anthropic-sdk-ruby/commit/a4bcfd76f9384c02bfb074ed57de8aba2face020))
* **tests:** bump steady to v0.19.6 ([e34f523](https://github.com/anthropics/anthropic-sdk-ruby/commit/e34f5236c9d2aa6fa78c7562af7f89aa70fe373b))
* **tests:** bump steady to v0.19.7 ([577310d](https://github.com/anthropics/anthropic-sdk-ruby/commit/577310d77b14972f657d5946b661298cadbff31a))
* **tests:** bump steady to v0.20.1 ([dcf51d2](https://github.com/anthropics/anthropic-sdk-ruby/commit/dcf51d293d46d719c0fe09b4410dcb5445adcabc))
* **tests:** bump steady to v0.20.2 ([5c52306](https://github.com/anthropics/anthropic-sdk-ruby/commit/5c523068dadf801f50b1d39d53bbcce07a5d0722))

## 1.25.0 (2026-03-18)

Full Changelog: [v1.24.0...v1.25.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.24.0...v1.25.0)

### Features

* **api:** manual updates ([b08cc0d](https://github.com/anthropics/anthropic-sdk-ruby/commit/b08cc0d8165bb47207e1fabe6738f7a8f59cdaa8))
* **api:** manual updates ([6e54a17](https://github.com/anthropics/anthropic-sdk-ruby/commit/6e54a172886f85bc936fb570a01a1e105fba2efb))


### Chores

* **internal:** tweak CI branches ([3870094](https://github.com/anthropics/anthropic-sdk-ruby/commit/387009475a97f22752895b4e4abec8c751ba23d4))

## 1.24.0 (2026-03-16)

Full Changelog: [v1.23.0...v1.24.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.23.0...v1.24.0)

### Features

* **api:** chore(config): clean up model enum list ([#31](https://github.com/anthropics/anthropic-sdk-ruby/issues/31)) ([8549634](https://github.com/anthropics/anthropic-sdk-ruby/commit/8549634385a81b071ac05f02c74a5d5d36ea98fa))
* **api:** GA thinking-display-setting ([227f58a](https://github.com/anthropics/anthropic-sdk-ruby/commit/227f58acb9944be56d21ea9fe46af8b5d9e1c891))
* **tests:** update mock server ([2312be3](https://github.com/anthropics/anthropic-sdk-ruby/commit/2312be3b2f0f9846d70fa5ee7264463452349e21))


### Bug Fixes

* **client:** update model references from claude-3-opus-20240229 to claude-opus-4-6 ([#831](https://github.com/anthropics/anthropic-sdk-ruby/issues/831)) ([0c56fe4](https://github.com/anthropics/anthropic-sdk-ruby/commit/0c56fe4e7d279b9228613982f97c4836d7267a43))
* properly mock time in ruby ci tests ([a56c1fe](https://github.com/anthropics/anthropic-sdk-ruby/commit/a56c1fe2bb14d1238855c41c791d69b44904f691))


### Chores

* **internal:** codegen related update ([0cf7f7e](https://github.com/anthropics/anthropic-sdk-ruby/commit/0cf7f7e485248290f54a83e907fb9623585c15f5))
* **internal:** codegen related update ([a2218e5](https://github.com/anthropics/anthropic-sdk-ruby/commit/a2218e53a85e7544bedc8b55c8e5a9d4ef4dd35c))
* **internal:** codegen related update ([b77acd4](https://github.com/anthropics/anthropic-sdk-ruby/commit/b77acd489387413cda40134f6a9463dfe850c71d))
* **tests:** unskip tests that are now supported in steady ([9fe434d](https://github.com/anthropics/anthropic-sdk-ruby/commit/9fe434d6afdc979897754e5127c56f541bb6eb76))


### Documentation

* streamline README, centralize documentation at docs.anthropic.com ([396688b](https://github.com/anthropics/anthropic-sdk-ruby/commit/396688b823bf08690714c4f42160b4aa20d86880))

## 1.23.0 (2026-02-19)

Full Changelog: [v1.22.0...v1.23.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.22.0...v1.23.0)

### Features

* **api:** Add top-level cache control (automatic caching) ([612806b](https://github.com/anthropics/anthropic-sdk-ruby/commit/612806bddee36afc3976fa6a4723b0c6df7e6012))
* **api:** Deprecate haiku-3 ([66ac4a8](https://github.com/anthropics/anthropic-sdk-ruby/commit/66ac4a8ceca44fc2b4d3a68c1ce87c0c05bea5f5))


### Chores

* update mock server docs ([56f16bd](https://github.com/anthropics/anthropic-sdk-ruby/commit/56f16bd36802f804fb6a62735c330ebc22a11fe0))

## 1.22.0 (2026-02-18)

Full Changelog: [v1.21.0...v1.22.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.21.0...v1.22.0)

### Features

* **api:** fix shared UserLocation and error code types ([b1e9684](https://github.com/anthropics/anthropic-sdk-ruby/commit/b1e9684d4eb5e9af91798d8e22e28f003312ffe6))

## 1.21.0 (2026-02-18)

Full Changelog: [v1.20.0...v1.21.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.20.0...v1.21.0)

### Features

* **api:** manual updates ([3e6a003](https://github.com/anthropics/anthropic-sdk-ruby/commit/3e6a00343dd617f94eeeb27b25571dff3ce54b8b))

## 1.20.0 (2026-02-17)

Full Changelog: [v1.19.0...v1.20.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.19.0...v1.20.0)

### Features

* **api:** Releasing claude-sonnet-4-6 ([389bc47](https://github.com/anthropics/anthropic-sdk-ruby/commit/389bc4755468998ffed4841c9e1a054957224152))


### Bug Fixes

* **api:** fix spec errors ([85567d3](https://github.com/anthropics/anthropic-sdk-ruby/commit/85567d31b7520311f6607a7a0af682c513ad32e1))

## 1.19.0 (2026-02-07)

Full Changelog: [v1.18.1...v1.19.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.18.1...v1.19.0)

### Features

* **api:** enabling fast-mode in claude-opus-4-6 ([c86a64f](https://github.com/anthropics/anthropic-sdk-ruby/commit/c86a64f3125256dcb0acf68512654803f2505b52))

## 1.18.1 (2026-02-07)

Full Changelog: [v1.18.0...v1.18.1](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.18.0...v1.18.1)

### Bug Fixes

* **client:** loosen json header parsing ([8597448](https://github.com/anthropics/anthropic-sdk-ruby/commit/8597448c96556a98d0c07ae78c3867dbc3b356ed))

## 1.18.0 (2026-02-05)

Full Changelog: [v1.17.0...v1.18.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.17.0...v1.18.0)

### Features

* **api:** Release Claude Opus 4.6, adaptive thinking, and other features ([53027e2](https://github.com/anthropics/anthropic-sdk-ruby/commit/53027e2d56db596ca8a42558d848ebd22075a854))


### Bug Fixes

* **client:** always add content-length to post body, even when empty ([359dcee](https://github.com/anthropics/anthropic-sdk-ruby/commit/359dcee68a26733fe1ee884a393aed88fd28b05b))


### Chores

* **ci:** remove claude-code-review workflow ([4d513ef](https://github.com/anthropics/anthropic-sdk-ruby/commit/4d513efcb8d074bd70efc4513bdcc5a0872e7171))
* **docs:** remove www prefix ([306cdf9](https://github.com/anthropics/anthropic-sdk-ruby/commit/306cdf9962dba36b35a83eaaa7e5be166fc5a35f))

## 1.17.0 (2026-01-29)

Full Changelog: [v1.16.3...v1.17.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.16.3...v1.17.0)

### Features

* **api:** add support for Structured Outputs in the Messages API ([06e1fd9](https://github.com/anthropics/anthropic-sdk-ruby/commit/06e1fd93f073462f887a933af1dbca17138980c7))
* **api:** migrate sending message format in output_config rather than output_format ([13ac36e](https://github.com/anthropics/anthropic-sdk-ruby/commit/13ac36e97e8898d46b802c540b7dba7272247108))
* **client:** migrate output config ([#784](https://github.com/anthropics/anthropic-sdk-ruby/issues/784)) ([d055b2b](https://github.com/anthropics/anthropic-sdk-ruby/commit/d055b2b172ad951cf6b20bea709c8bd3b4f345c6))


### Chores

* add cgi gem as explicit dependency ([b9ef072](https://github.com/anthropics/anthropic-sdk-ruby/commit/b9ef072be4d8ecd4f12e90403183b0ced5cb360f))
* **client:** mark claude-3-5-haiku as deprecated ([2ed73fd](https://github.com/anthropics/anthropic-sdk-ruby/commit/2ed73fde07fa480ff55d67b47442deebb76bc1e5))
* **internal:** update `actions/checkout` version ([2f82126](https://github.com/anthropics/anthropic-sdk-ruby/commit/2f8212603e7a6b7a96afaa3cfd19a55a0853f49c))
* **internal:** use different example values for some enums ([13d8b68](https://github.com/anthropics/anthropic-sdk-ruby/commit/13d8b68d290c11497faed22e2eda1778187bf2ec))

## 1.16.3 (2026-01-05)

Full Changelog: [v1.16.2...v1.16.3](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.16.2...v1.16.3)

### Bug Fixes

* Use proper module name for structured output parsing ([#769](https://github.com/anthropics/anthropic-sdk-ruby/issues/769)) ([fdbe433](https://github.com/anthropics/anthropic-sdk-ruby/commit/fdbe433cbcbe5a8611410338f7e0d47a727575be))


### Chores

* **ci:** Add Claude Code GitHub Workflow ([#772](https://github.com/anthropics/anthropic-sdk-ruby/issues/772)) ([6ebfa59](https://github.com/anthropics/anthropic-sdk-ruby/commit/6ebfa59913de26aece1d946a0cfaad168cd5f632))

## 1.16.2 (2025-12-18)

Full Changelog: [v1.16.1...v1.16.2](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.16.1...v1.16.2)

### Bug Fixes

* issue where json.parse errors when receiving HTTP 204 with nobody ([b453645](https://github.com/anthropics/anthropic-sdk-ruby/commit/b453645abf738e713303f53f904936a49942a86d))

## 1.16.1 (2025-12-16)

Full Changelog: [v1.16.0...v1.16.1](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.16.0...v1.16.1)

### Bug Fixes

* calling `break` out of streams should be instantaneous ([517711f](https://github.com/anthropics/anthropic-sdk-ruby/commit/517711fd1c91fffa83c3bbdba50a0d1b6964adfc))

## 1.16.0 (2025-11-24)

Full Changelog: [v1.15.2...v1.16.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.15.2...v1.16.0)

### Features

* **api:** adds support for Claude Opus 4.5, Effort, Advance Tool Use Features, Autocompaction, and Computer Use v5 ([54d3512](https://github.com/anthropics/anthropic-sdk-ruby/commit/54d3512144cdcecaa44aa6f096cf7bc9b838528e))


### Chores

* explicitly require "base64" gem ([1224a32](https://github.com/anthropics/anthropic-sdk-ruby/commit/1224a32052d701ffe6c36b999e536a0893faf8e9))

## 1.15.2 (2025-11-19)

Full Changelog: [v1.15.1...v1.15.2](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.15.1...v1.15.2)

### Bug Fixes

* **structured outputs:** use correct beta header ([0e92bf3](https://github.com/anthropics/anthropic-sdk-ruby/commit/0e92bf33ddaedf8b29adada9bfa44dab9b51f518))

## 1.15.1 (2025-11-14)

Full Changelog: [v1.15.0...v1.15.1](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.15.0...v1.15.1)

## 1.15.0 (2025-11-14)

Full Changelog: [v1.14.0...v1.15.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.14.0...v1.15.0)

### Features

* **api:** add support for structured outputs beta ([1a4ec00](https://github.com/anthropics/anthropic-sdk-ruby/commit/1a4ec00f3eb519f23fd29eb6a18b256aa2002c11))

## 1.14.0 (2025-11-07)

Full Changelog: [v1.13.0...v1.14.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.13.0...v1.14.0)

### Features

* run-tools implementation ([#714](https://github.com/anthropics/anthropic-sdk-ruby/issues/714)) ([5cf7298](https://github.com/anthropics/anthropic-sdk-ruby/commit/5cf72982d25f97052cb87270293434e16a330818))


### Bug Fixes

* better thread safety via early initializing SSL store during HTTP client creation ([3a9531c](https://github.com/anthropics/anthropic-sdk-ruby/commit/3a9531c5b46da4d77647b14a3e8b20e3713c6da3))


### Chores

* **client:** send user-agent header ([57b22be](https://github.com/anthropics/anthropic-sdk-ruby/commit/57b22bebbc1b5c1bf676103c997e0aabdc065838))
* **internal:** codegen related update ([15188e3](https://github.com/anthropics/anthropic-sdk-ruby/commit/15188e3963c05e4594d449a0ef871f9ae6b41ed3))

## 1.13.0 (2025-10-29)

Full Changelog: [v1.12.0...v1.13.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.12.0...v1.13.0)

### Features

* add headers and status method to MessageStream ([#727](https://github.com/anthropics/anthropic-sdk-ruby/issues/727)) ([71fe5d0](https://github.com/anthropics/anthropic-sdk-ruby/commit/71fe5d072d3ba174383b7469c94375273d454ed3))
* **api:** add ability to clear thinking in context management ([c597009](https://github.com/anthropics/anthropic-sdk-ruby/commit/c5970096e8e35cc4cf04db328dd7a0f36f10de2a))
* handle thread interrupts in the core HTTP client ([ed4243d](https://github.com/anthropics/anthropic-sdk-ruby/commit/ed4243de16f67db3aa1cf2a01e671a481a96074e))


### Bug Fixes

* **client:** remove duplicate model ([3652886](https://github.com/anthropics/anthropic-sdk-ruby/commit/36528863de526228434352fab00d28bdc365ade8))


### Chores

* **api:** mark older sonnet models as deprecated ([071c146](https://github.com/anthropics/anthropic-sdk-ruby/commit/071c14698878c7d4bccac73f91ea48d6ffcf8c55))
* **internal:** refactor message stream header and status retrieval ([#731](https://github.com/anthropics/anthropic-sdk-ruby/issues/731)) ([f763a1d](https://github.com/anthropics/anthropic-sdk-ruby/commit/f763a1df50369391ec235890d24ef01181f493df))

## 1.12.0 (2025-10-16)

Full Changelog: [v1.11.0...v1.12.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.11.0...v1.12.0)

### Features

* **api:** adding support for agent skills ([0e6b431](https://github.com/anthropics/anthropic-sdk-ruby/commit/0e6b431be2767a9674f80e3764955d8a5531cfec))

## 1.11.0 (2025-10-15)

Full Changelog: [v1.10.1...v1.11.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.10.1...v1.11.0)

### Features

* **api:** manual updates ([0088614](https://github.com/anthropics/anthropic-sdk-ruby/commit/008861485c50c3d17f54fa96b32b2ebe70f3dcbd))


### Bug Fixes

* absolutely qualified uris should always override the default ([cb93cb0](https://github.com/anthropics/anthropic-sdk-ruby/commit/cb93cb060fbb07b3312d25a25c9bbb2576ca67ca))
* should not reuse buffers for `IO.copy_stream` interop ([3660d10](https://github.com/anthropics/anthropic-sdk-ruby/commit/3660d10b1a729306a1091126facbcf77e60dfc79))


### Chores

* ignore linter error for tests having large collections ([464c042](https://github.com/anthropics/anthropic-sdk-ruby/commit/464c042cd2b20e50718ff734037632ae47edb9ea))

## 1.10.1 (2025-10-06)

Full Changelog: [v1.10.0...v1.10.1](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.10.0...v1.10.1)

### Bug Fixes

* always send `filename=...` for multipart requests where a file is expected ([0ffb017](https://github.com/anthropics/anthropic-sdk-ruby/commit/0ffb017c542b98891c6fcee76d7e3f3cb7ae5f26))
* bedrock signing issue with retried requests ([#719](https://github.com/anthropics/anthropic-sdk-ruby/issues/719)) ([69372ed](https://github.com/anthropics/anthropic-sdk-ruby/commit/69372edca8cca2529d04baafa58160890c7b95a4))
* coroutine leaks from connection pool ([7b9fb31](https://github.com/anthropics/anthropic-sdk-ruby/commit/7b9fb31c9d7d5407dee7203263001ba1050750b4))


### Chores

* **client:** add context-management-2025-06-27 beta header ([067535d](https://github.com/anthropics/anthropic-sdk-ruby/commit/067535dbcc44cc244497faeca7943a435f09c49f))
* **client:** add model-context-window-exceeded-2025-08-26 beta header ([b12c86f](https://github.com/anthropics/anthropic-sdk-ruby/commit/b12c86f80f45b6dee023c2bfc14895bf93348105))

## 1.10.0 (2025-09-29)

Full Changelog: [v1.9.0...v1.10.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.9.0...v1.10.0)

### Features

* **api:** adds support for Claude Sonnet 4.5 and context management features ([3a3cad6](https://github.com/anthropics/anthropic-sdk-ruby/commit/3a3cad636f05c4e395e6078aa7b429c464ad66aa))
* expose response headers for both streams and errors ([9bfbae1](https://github.com/anthropics/anthropic-sdk-ruby/commit/9bfbae1483ce10852f7d89f1a598ed41a3f057e5))


### Bug Fixes

* always send filename in content-disposition headers ([#126](https://github.com/anthropics/anthropic-sdk-ruby/issues/126)) ([0e665f3](https://github.com/anthropics/anthropic-sdk-ruby/commit/0e665f34f0d736a400e0ab8b82cad7ccaf0845b1))
* **internal:** use null byte as file separator in the fast formatting script ([beae717](https://github.com/anthropics/anthropic-sdk-ruby/commit/beae717a7ce89349456e6a50b261c606ffce7759))
* shorten multipart boundary sep to less than RFC specificed max length ([40226f9](https://github.com/anthropics/anthropic-sdk-ruby/commit/40226f94c36291e84b0aef86a9058080ba94640b))


### Performance Improvements

* faster code formatting ([47de8dd](https://github.com/anthropics/anthropic-sdk-ruby/commit/47de8dd9fc0f10dcd623cbe394d802c5e2dc00af))


### Chores

* allow fast-format to use bsd sed as well ([ea0324c](https://github.com/anthropics/anthropic-sdk-ruby/commit/ea0324c0f1aadfc870b0ddc6438728fed44b12f2))
* do not install brew dependencies in ./scripts/bootstrap by default ([2091081](https://github.com/anthropics/anthropic-sdk-ruby/commit/209108181b9ab99ff224cf15910af674451ed477))
* **internal:** fix tests ([59ce934](https://github.com/anthropics/anthropic-sdk-ruby/commit/59ce9348b0d17c9ecd8ccb83fd16c8aff743dc8b))

## 1.9.0 (2025-09-10)

Full Changelog: [v1.8.0...v1.9.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.8.0...v1.9.0)

### Features

* **api:** adds support for Documents in tool results ([91e23c1](https://github.com/anthropics/anthropic-sdk-ruby/commit/91e23c14525ba91fa63eab1ab901c7d8782aa6b3))
* **api:** adds support for web_fetch_20250910 tool ([631783d](https://github.com/anthropics/anthropic-sdk-ruby/commit/631783ddbbcc0aab95172b3dd4d6cbd29e0ec507))


### Bug Fixes

* unnecessarily long multipart boundary length ([#124](https://github.com/anthropics/anthropic-sdk-ruby/issues/124))  ([69aa4c8](https://github.com/anthropics/anthropic-sdk-ruby/commit/69aa4c8c918b3d401933efaba6440164c6eb6962))

## 1.8.0 (2025-09-02)

Full Changelog: [v1.7.0...v1.8.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.7.0...v1.8.0)

### Features

* **client:** adds support for code-execution-2025-08-26 tool ([28e554e](https://github.com/anthropics/anthropic-sdk-ruby/commit/28e554ec75e8c34d20ef1e021672f9a02d5be3ec))
* input schemas ([#660](https://github.com/anthropics/anthropic-sdk-ruby/issues/660)) ([3e062c0](https://github.com/anthropics/anthropic-sdk-ruby/commit/3e062c03b0fc964877095a34cb69de9ba63dfa19))


### Bug Fixes

* bump sorbet version and fix new type errors from the breaking change ([3c4f15d](https://github.com/anthropics/anthropic-sdk-ruby/commit/3c4f15d8f4115d6da6d8589856e7654162f91110))
* correctly raise errors encountered during streaming ([be9bc45](https://github.com/anthropics/anthropic-sdk-ruby/commit/be9bc45d96ac227fd5648281199a7c8dd234897d))


### Chores

* add json schema comment for rubocop.yml ([3fce402](https://github.com/anthropics/anthropic-sdk-ruby/commit/3fce4021da72749b127adacee9436327d4b03f60))

## 1.7.0 (2025-08-13)

Full Changelog: [v1.6.0...v1.7.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.6.0...v1.7.0)

### Features

* **api:** makes 1 hour TTL Cache Control generally available ([c2dbf3b](https://github.com/anthropics/anthropic-sdk-ruby/commit/c2dbf3bcc3137b53db4d0a5779a014d4c59609bc))


### Chores

* deprecate older claude-3-5 sonnet models ([#679](https://github.com/anthropics/anthropic-sdk-ruby/issues/679)) ([4a3fb20](https://github.com/anthropics/anthropic-sdk-ruby/commit/4a3fb2042b20ca34346e2fa914c77713e664b922))

## 1.6.0 (2025-08-12)

Full Changelog: [v1.5.0...v1.6.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.5.0...v1.6.0)

### Features

* **betas:** add context-1m-2025-08-07 ([5bb5064](https://github.com/anthropics/anthropic-sdk-ruby/commit/5bb506416852bcd0c893c643831ec6e52a2cc79d))


### Chores

* collect metadata from type DSL ([69114b1](https://github.com/anthropics/anthropic-sdk-ruby/commit/69114b159e3710c467cbb7c55b8b7526cb5ea8e7))
* **internal:** update comment in script ([c5bd3b1](https://github.com/anthropics/anthropic-sdk-ruby/commit/c5bd3b144ad399c114e644437820a8785e7399f0))
* **internal:** update test skipping reason ([6d7c586](https://github.com/anthropics/anthropic-sdk-ruby/commit/6d7c58606a88e6a34b16f19006e44dbf17d657c0))
* update @stainless-api/prism-cli to v5.15.0 ([356427c](https://github.com/anthropics/anthropic-sdk-ruby/commit/356427c4ec83d134dbcccdf27915eee65e5e8daa))

## 1.5.0 (2025-08-08)

Full Changelog: [v1.4.1...v1.5.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.4.1...v1.5.0)

### Features

* **api:** search result content blocks ([9a94866](https://github.com/anthropics/anthropic-sdk-ruby/commit/9a9486664e10ce0d02967ab1d5360357ffb72a66))


### Bug Fixes

* aws bedrock base url ([#673](https://github.com/anthropics/anthropic-sdk-ruby/issues/673)) ([b2996b9](https://github.com/anthropics/anthropic-sdk-ruby/commit/b2996b9349b047c53232ecd63823110ad90c71c3))

## 1.4.1 (2025-08-07)

Full Changelog: [v1.4.0...v1.4.1](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.4.0...v1.4.1)

### Bug Fixes

* aws bedrock should sign each request follow retries ([#672](https://github.com/anthropics/anthropic-sdk-ruby/issues/672)) ([df9f4e1](https://github.com/anthropics/anthropic-sdk-ruby/commit/df9f4e1aa7e7211dab3d36dd9093092d20649359))

## 1.4.0 (2025-08-05)

Full Changelog: [v1.3.0...v1.4.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.3.0...v1.4.0)

### Features

* **api:** add claude-opus-4-1-20250805 ([2477a05](https://github.com/anthropics/anthropic-sdk-ruby/commit/2477a05b8b26b047df178264db7d0764ca954954))
* **api:** adds support for text_editor_20250728 tool ([dff36db](https://github.com/anthropics/anthropic-sdk-ruby/commit/dff36db0eb8b7077ba311f3815eb0065422c2fd4))
* update streaming error message to say 'required' not 'recommended' ([6272ddd](https://github.com/anthropics/anthropic-sdk-ruby/commit/6272ddd9cd3ae0110afee98159516c3232c65832))


### Chores

* **ci:** setup Ruby on release job ([#111](https://github.com/anthropics/anthropic-sdk-ruby/issues/111)) ([bb5d08f](https://github.com/anthropics/anthropic-sdk-ruby/commit/bb5d08f052b3e65f70d345c45ce59e3e8fe282f3))
* **client:** add TextEditor_20250429 tool ([3b344dc](https://github.com/anthropics/anthropic-sdk-ruby/commit/3b344dcf2dc759a0a01a1061573115c7a6c8a449))
* **internal:** increase visibility of internal helper method ([72fb96c](https://github.com/anthropics/anthropic-sdk-ruby/commit/72fb96cdcdb2a6436aaf6d908f010ae16c08bd33))

## 1.3.0 (2025-07-28)

Full Changelog: [v1.2.0...v1.3.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.2.0...v1.3.0)

### Features

* **api:** removed older deprecated models ([47de6c2](https://github.com/anthropics/anthropic-sdk-ruby/commit/47de6c2860fabd344374aed733df1bcb17988454))
* **client:** add beta stream implementation and fine grained tool streaming example ([2856b81](https://github.com/anthropics/anthropic-sdk-ruby/commit/2856b8119b99e6487093df3f49216ecc8d1bd3e3))
* **client:** add beta stream implementation and fine grained tool streaming example ([bc87fd4](https://github.com/anthropics/anthropic-sdk-ruby/commit/bc87fd4afd94a48301fec548a0e7b21f44a24a59))


### Bug Fixes

* **internal:** ensure sorbet test always runs serially ([0b39a19](https://github.com/anthropics/anthropic-sdk-ruby/commit/0b39a1908587597ca5836872333541307f24bdf2))
* **internal:** ensure vertex client test ordering ([#667](https://github.com/anthropics/anthropic-sdk-ruby/issues/667)) ([d7439fa](https://github.com/anthropics/anthropic-sdk-ruby/commit/d7439fa58664d9a533cacca6a299b3dbbe43ec7f))


### Chores

* add basic tool use example ([#107](https://github.com/anthropics/anthropic-sdk-ruby/issues/107)) ([4452119](https://github.com/anthropics/anthropic-sdk-ruby/commit/445211929b09ff0be9406aad1b3f3604d8bf3794))
* add Darwin to PLATFORMS in Gemfile.lock ([#104](https://github.com/anthropics/anthropic-sdk-ruby/issues/104)) ([aa5bcbe](https://github.com/anthropics/anthropic-sdk-ruby/commit/aa5bcbedc48cc9a49ba14050fa3ad934a6f95c99))
* **internal:** run formatter ([87ce979](https://github.com/anthropics/anthropic-sdk-ruby/commit/87ce979a06108f980e8c867d43166fbeeff02ec3))
* update contribute.md ([aa928a0](https://github.com/anthropics/anthropic-sdk-ruby/commit/aa928a09f08250c9e6e93b884761eb35a9d5b6b4))

## 1.2.0 (2025-07-18)

Full Changelog: [v1.1.1...v1.2.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.1.1...v1.2.0)

### Features

* **api:** add support for Search Result Content Blocks ([158a7ce](https://github.com/anthropics/anthropic-sdk-ruby/commit/158a7ced1013c3af956554caf41ee08ec5d1db3c))
* **api:** api update ([cd22765](https://github.com/anthropics/anthropic-sdk-ruby/commit/cd2276536c7960a4f7276ceb9baba8ba5aec196e))
* **api:** manual updates ([7f51b33](https://github.com/anthropics/anthropic-sdk-ruby/commit/7f51b336943422d230d8704583f42dc6f8a3ac62))
* **client:** add breaking change detection to CI ([52e342f](https://github.com/anthropics/anthropic-sdk-ruby/commit/52e342fe8c8231ad6b6b6ff68ed522033cd503c7))
* **client:** add support for new text_editor_20250429 tool ([9049af2](https://github.com/anthropics/anthropic-sdk-ruby/commit/9049af2f634f88d867104f2dc0ddc6396f5f8031))
* streaming helpers ([#627](https://github.com/anthropics/anthropic-sdk-ruby/issues/627)) ([43fbbf8](https://github.com/anthropics/anthropic-sdk-ruby/commit/43fbbf8a39ac1d99920845ba19da43d7419a5e73))
* **vertex:** support global region endpoint ([da8c452](https://github.com/anthropics/anthropic-sdk-ruby/commit/da8c452a22c56780f311f4f1ab3477a48ac46891))


### Bug Fixes

* `to_sorbet_type` should not return branded types ([2658903](https://github.com/anthropics/anthropic-sdk-ruby/commit/2658903f13178a133ca679f4b87615e9cddcd813))
* **ci:** release-doctor — report correct token name ([e30183e](https://github.com/anthropics/anthropic-sdk-ruby/commit/e30183e5561070dfd3dfe041f48e76765975cb3b))
* **client:** deprecate BetaBase64PDFBlock in favor of BetaRequestDocumentBlock ([f75705b](https://github.com/anthropics/anthropic-sdk-ruby/commit/f75705bfb4af3160b2fa7208adfad10719cd17a7))
* default content-type for text in multi-part formdata uploads should be text/plain ([0a91592](https://github.com/anthropics/anthropic-sdk-ruby/commit/0a915925fc93ca7ad191bab33dba8c72b6c48a2a))
* **internal:** fix: should publish to ruby gems when a release is created ([cc88c6c](https://github.com/anthropics/anthropic-sdk-ruby/commit/cc88c6c7c164c5bb1937e12cefb4d91f05fec157))
* issue where we cannot mutate arrays on base model derivatives ([446c8be](https://github.com/anthropics/anthropic-sdk-ruby/commit/446c8be0eb77a29641d472ea36cbaf6f786f7e3a))


### Chores

* add `license` to the gemspec ([#101](https://github.com/anthropics/anthropic-sdk-ruby/issues/101)) ([af509a7](https://github.com/anthropics/anthropic-sdk-ruby/commit/af509a735c0e985e615f9279bc070dc090874df8))
* add RBS types for helpers/streaming ([#631](https://github.com/anthropics/anthropic-sdk-ruby/issues/631)) ([0d7941d](https://github.com/anthropics/anthropic-sdk-ruby/commit/0d7941df6628b1500f7e7e8def88f613d7bcf2fa))
* **api:** mark claude-3-opus-20240229 as deprecated ([1edd9bd](https://github.com/anthropics/anthropic-sdk-ruby/commit/1edd9bdf0bf508f5467daf92c4b1db11128d70ea))
* **api:** update BetaCitationSearchResultLocation ([b294f7e](https://github.com/anthropics/anthropic-sdk-ruby/commit/b294f7e2bfd44d01504eeb7e30b37926ca7200e2))
* **ci:** enable for pull requests ([31bbb43](https://github.com/anthropics/anthropic-sdk-ruby/commit/31bbb43d02cc56505ad5ec8d737801b73f9f5fd8))
* **ci:** link to correct github repo ([37b5902](https://github.com/anthropics/anthropic-sdk-ruby/commit/37b59027a26268ad5bb20ee6530c7f0c630bc5b5))
* **ci:** only run for pushes and fork pull requests ([8d3c942](https://github.com/anthropics/anthropic-sdk-ruby/commit/8d3c9425afe873a49e403c7a8a36f14642191a89))
* **internal:** allow streams to also be unwrapped on a per-row basis ([a271d21](https://github.com/anthropics/anthropic-sdk-ruby/commit/a271d21d2f01a9f7c9c2d126b1f3d9b0611dd8cd))
* **internal:** codegen related update ([8b12fd6](https://github.com/anthropics/anthropic-sdk-ruby/commit/8b12fd6e8ec1c06d3cbf7d20c63c6933538d0983))
* remove workaround for updating arrays in place in streaming ([#643](https://github.com/anthropics/anthropic-sdk-ruby/issues/643)) ([e0a30b8](https://github.com/anthropics/anthropic-sdk-ruby/commit/e0a30b8128624566f673ac77f97c305953b11c63))


### Documentation

* model in examples ([18ba0b6](https://github.com/anthropics/anthropic-sdk-ruby/commit/18ba0b62bd8f87b84766265726090ca2265a64b7))
* update documentation in MessageStream ([#630](https://github.com/anthropics/anthropic-sdk-ruby/issues/630)) ([4795c73](https://github.com/anthropics/anthropic-sdk-ruby/commit/4795c73f0628d2bc710f77bd0868be18c53ec31a))
* update models and non-beta ([a4ea04e](https://github.com/anthropics/anthropic-sdk-ruby/commit/a4ea04eaf88e608612512d39d07051842beaf500))

## 1.1.1 (2025-05-28)

Full Changelog: [v1.1.0...v1.1.1](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.1.0...v1.1.1)

### Bug Fixes

* prevent rubocop from mangling `===` to `is_a?` check ([303ad55](https://github.com/anthropics/anthropic-sdk-ruby/commit/303ad550c542c726b2ce8bc3d53e01108af634d5))
* sorbet types for enums, and make tapioca detection ignore `tapioca dsl` ([fb289a1](https://github.com/anthropics/anthropic-sdk-ruby/commit/fb289a1be37379cea207b024e0fb4503ea174639))


### Chores

* add more examples ([e14665e](https://github.com/anthropics/anthropic-sdk-ruby/commit/e14665e4e236cce4a17de06507d1b855d1d153d2))
* image example ([#621](https://github.com/anthropics/anthropic-sdk-ruby/issues/621)) ([9bdc648](https://github.com/anthropics/anthropic-sdk-ruby/commit/9bdc6487d77d856c87d658917f53faa6f12bc38f))
* **internal:** fix release workflows ([fffb4b8](https://github.com/anthropics/anthropic-sdk-ruby/commit/fffb4b8eeff759ac98e9cfb5d778b014336e2956))
* more examples ([#619](https://github.com/anthropics/anthropic-sdk-ruby/issues/619)) ([e14665e](https://github.com/anthropics/anthropic-sdk-ruby/commit/e14665e4e236cce4a17de06507d1b855d1d153d2))

## 1.1.0 (2025-05-22)

Full Changelog: [v1.0.0...v1.1.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v1.0.0...v1.1.0)

### Features

* **api:** add claude 4 models, files API, code execution tool, MCP connector and more ([5dd465d](https://github.com/anthropics/anthropic-sdk-ruby/commit/5dd465dac56891b5f21e51e73edac15131d04453))


### Chores

* use fully qualified names for yard annotations and rbs aliases ([80332a0](https://github.com/anthropics/anthropic-sdk-ruby/commit/80332a019ae8bb49d839516256fc4314db7648b9))

## 1.0.0 (2025-05-21)

Full Changelog: [v0.1.0-beta.9...v1.0.0](https://github.com/anthropics/anthropic-sdk-ruby/compare/v0.1.0-beta.9...v1.0.0)

### Chores

* force utf-8 locale via `RUBYOPT` when formatting ([55bfa9d](https://github.com/anthropics/anthropic-sdk-ruby/commit/55bfa9d146b9f983d20a01b180f968c0649d171b))
* **internal:** version bump ([595b2c8](https://github.com/anthropics/anthropic-sdk-ruby/commit/595b2c8221b79acb4814384a32f3beea822e3a8d))

## 0.1.0-beta.9 (2025-05-21)

Full Changelog: [v0.1.0-beta.8...v0.1.0-beta.9](https://github.com/anthropics/anthropic-sdk-ruby/compare/v0.1.0-beta.8...v0.1.0-beta.9)

### Features

* **api:** manual updates ([c68662a](https://github.com/anthropics/anthropic-sdk-ruby/commit/c68662a15bab31a97e332a3d667ec3b580276f7a))


### Bug Fixes

* correctly instantiate sorbet type aliases for enums and unions ([e79b78d](https://github.com/anthropics/anthropic-sdk-ruby/commit/e79b78def9c79c6602bdd05ae87022682255769d))


### Chores

* **internal:** version bump ([6d1c2e6](https://github.com/anthropics/anthropic-sdk-ruby/commit/6d1c2e6d8f50b1b4352af9cb27851f37127855ec))
* refine Yard and Sorbet types and ensure linting is turned on for examples ([530daaf](https://github.com/anthropics/anthropic-sdk-ruby/commit/530daaf8161c18635324a839bc0ba7a8d74204d6))
* remove beta message for GA release ([#613](https://github.com/anthropics/anthropic-sdk-ruby/issues/613)) ([e7cee11](https://github.com/anthropics/anthropic-sdk-ruby/commit/e7cee11d280381a5832917b984b1cf9598893eb7))
* remove legacy bedrock example ([#609](https://github.com/anthropics/anthropic-sdk-ruby/issues/609)) ([256fa36](https://github.com/anthropics/anthropic-sdk-ruby/commit/256fa36937ef642db16d126ee908f9760844b418))
* use sorbet union aliases where available ([a21753a](https://github.com/anthropics/anthropic-sdk-ruby/commit/a21753ab23550944f299c7deada3cbb03d12ad66))
* whitespaces ([f622e39](https://github.com/anthropics/anthropic-sdk-ruby/commit/f622e39936d338caa833bff46786d72a1855624a))


### Documentation

* README updates for GA release ([#602](https://github.com/anthropics/anthropic-sdk-ruby/issues/602)) ([6cdf0c3](https://github.com/anthropics/anthropic-sdk-ruby/commit/6cdf0c335642b64dd13825f8b3367d6f70990b3e))

## 0.1.0-beta.8 (2025-05-19)

Full Changelog: [v0.1.0-beta.7...v0.1.0-beta.8](https://github.com/anthropics/anthropic-sdk-ruby/compare/v0.1.0-beta.7...v0.1.0-beta.8)

### Chores

* **internal:** version bump ([8d8501b](https://github.com/anthropics/anthropic-sdk-ruby/commit/8d8501bc3b2f24c3519574c3f04d72720c599f15))

## 0.1.0-beta.7 (2025-05-15)

Full Changelog: [v0.1.0-beta.6...v0.1.0-beta.7](https://github.com/anthropics/anthropic-sdk-ruby/compare/v0.1.0-beta.6...v0.1.0-beta.7)

### ⚠ BREAKING CHANGES

* rename Vertex::Client and Bedrock::Client to VertexClient and BedrockClient

### Features

* bump default connection pool size limit to minimum of 99 ([5170cb6](https://github.com/anthropics/anthropic-sdk-ruby/commit/5170cb6172644012bb6f2580a6789c965088a01a))
* **client:** enable setting base URL from environment variable ([9cb10b1](https://github.com/anthropics/anthropic-sdk-ruby/commit/9cb10b1491761bb101269b92f4229183355ff77b))
* expose base client options as read only attributes ([2813fa7](https://github.com/anthropics/anthropic-sdk-ruby/commit/2813fa78dbc68c7c38cf0b00141f758fda2ff7c3))
* expose recursive `#to_h` conversion ([386a6a7](https://github.com/anthropics/anthropic-sdk-ruby/commit/386a6a78e1ca1f28841a6883d7a72433a9bd40a9))
* implement `#hash` for data containers ([f289994](https://github.com/anthropics/anthropic-sdk-ruby/commit/f2899941f30d6ce62414a1a866a5c9b47d54c340))
* rename Vertex::Client and Bedrock::Client to VertexClient and BedrockClient ([0506c4f](https://github.com/anthropics/anthropic-sdk-ruby/commit/0506c4f850ed6e289766ebcef7780aeee078398f))
* support sorbet aliases at the runtime ([239b6bb](https://github.com/anthropics/anthropic-sdk-ruby/commit/239b6bb99ad9a6549d30e15dfa7dffe7748fca3f))
* support specifying content-type with FilePart class ([d81f97d](https://github.com/anthropics/anthropic-sdk-ruby/commit/d81f97d27b72fcb30813d037c420657878f78c54))
* support webmock for testing ([91c3d67](https://github.com/anthropics/anthropic-sdk-ruby/commit/91c3d6748c9ead461bbffcd2fac8c621a357160c))


### Bug Fixes

* always send idempotency header when specified as a request option ([c53396e](https://github.com/anthropics/anthropic-sdk-ruby/commit/c53396ea8e8b3afdb572c338af34f7bb0a712151))
* **client:** send correct HTTP path ([4ff371b](https://github.com/anthropics/anthropic-sdk-ruby/commit/4ff371b538e07f3a2ab6c7c4be72616bf425789b))
* ensure gem release is unaffected by renaming ([9dbcb33](https://github.com/anthropics/anthropic-sdk-ruby/commit/9dbcb339381980f9e3e809dda6e9f9fe7133463e))
* **internal:** ensure formatting always uses c.utf-8 locale ([8cdaf4e](https://github.com/anthropics/anthropic-sdk-ruby/commit/8cdaf4ec891bb4b52af12f194d83a8a65d20f72d))
* **internal:** fix formatting script for macos ([acf7bb0](https://github.com/anthropics/anthropic-sdk-ruby/commit/acf7bb0313f4ead5b714864fcd8ca65e9a7a5999))
* **internal:** update gemspec name ([6e1994d](https://github.com/anthropics/anthropic-sdk-ruby/commit/6e1994d2742d7915aceec13b51e25c700c9b82c2))
* make a typo for `FilePart.content` ([8dee858](https://github.com/anthropics/anthropic-sdk-ruby/commit/8dee858a316df5faa7e9e9153f79eee8c558c4d3))
* vertex and bedrock sorbet types ([de4bf33](https://github.com/anthropics/anthropic-sdk-ruby/commit/de4bf3384ee0047e570baee5c7dfe13a2d53aa2b))


### Chores

* accept all nd-json mimetype variants ([1a0c3e3](https://github.com/anthropics/anthropic-sdk-ruby/commit/1a0c3e350ac480539d84fe11edb8bc8a7bde75ba))
* add generator safe directory ([cbaa546](https://github.com/anthropics/anthropic-sdk-ruby/commit/cbaa54667b544ac6afbe182fa88a59f4dda51b80))
* always check if current page is empty in `next_page?` ([ef41b35](https://github.com/anthropics/anthropic-sdk-ruby/commit/ef41b35500600a1c1f02f201832855762d49e2e2))
* amend Gemfile.lock SHA for git dependency ([617d7df](https://github.com/anthropics/anthropic-sdk-ruby/commit/617d7df30d5eec60d4c7af63a2954b6a945c4277))
* broadly detect json family of content-type headers ([eb41428](https://github.com/anthropics/anthropic-sdk-ruby/commit/eb41428c85973c2e664e053415e2777f0d2f39a7))
* **ci:** add timeout thresholds for CI jobs ([ea76f5c](https://github.com/anthropics/anthropic-sdk-ruby/commit/ea76f5c57dc556b094630150248b63a1ae7f431e))
* **ci:** only use depot for staging repos ([213392b](https://github.com/anthropics/anthropic-sdk-ruby/commit/213392bb8c4b3765684a68de2a6aea1e59c0692b))
* **ci:** run on more branches and use depot runners ([b85caa6](https://github.com/anthropics/anthropic-sdk-ruby/commit/b85caa6b9ccb6074a446f195d04b6e2eca07482d))
* consistently use string in examples, even for enums ([2f6528e](https://github.com/anthropics/anthropic-sdk-ruby/commit/2f6528e4f6b4b6317e3f1903bd1381423f0aa8eb))
* documentation improvements ([e479e74](https://github.com/anthropics/anthropic-sdk-ruby/commit/e479e7423fd7db99723af7e000af7915d9025128))
* explicitly mark apis public under `Internal` module ([5adf74c](https://github.com/anthropics/anthropic-sdk-ruby/commit/5adf74c6032dd6bc304f936968d1f90391fc8654))
* fix misc linting / minor issues ([753f93a](https://github.com/anthropics/anthropic-sdk-ruby/commit/753f93acc061764313883e12c3e2c21a65c89344))
* **internal:** always run post-processing when formatting when syntax_tree ([6b66ae9](https://github.com/anthropics/anthropic-sdk-ruby/commit/6b66ae9b0b7bcb695a531ea37242b6ab666490b7))
* **internal:** annotate request options with type aliases in sorbet ([78301c8](https://github.com/anthropics/anthropic-sdk-ruby/commit/78301c845d2f19ca67af13310443699801ca715b))
* **internal:** codegen related update ([c8424fb](https://github.com/anthropics/anthropic-sdk-ruby/commit/c8424fb051fdd61fa9ea747acb3df264409b01e7))
* **internal:** codegen related update ([ea9c02e](https://github.com/anthropics/anthropic-sdk-ruby/commit/ea9c02ed98b2db9103353d5a427daa2fe5531782))
* **internal:** codegen related update ([e60bcc4](https://github.com/anthropics/anthropic-sdk-ruby/commit/e60bcc4b11cd93720300277d28302d86d8566762))
* **internal:** codegen related update ([453af53](https://github.com/anthropics/anthropic-sdk-ruby/commit/453af530dea415d610566e2f8a88f317b5950c0f))
* **internal:** contribute.md and contributor QoL improvements ([c48b418](https://github.com/anthropics/anthropic-sdk-ruby/commit/c48b418733b923bf8d470004df4a179aba989e96))
* **internal:** improve response envelope unwrap functionality ([b807072](https://github.com/anthropics/anthropic-sdk-ruby/commit/b8070726b4d2b2d2612e4141a4c5122935715f76))
* **internal:** loosen internal type restrictions ([7675f8e](https://github.com/anthropics/anthropic-sdk-ruby/commit/7675f8efad31278d372ac1d778fe542202706681))
* **internal:** minor sync ([14829b1](https://github.com/anthropics/anthropic-sdk-ruby/commit/14829b1c97379325af6c716fd25eec7cf75eb7bc))
* **internal:** minor touch ups on sdk internals ([3b4a873](https://github.com/anthropics/anthropic-sdk-ruby/commit/3b4a873177d9cdddcb6c07440619da007615c0bd))
* **internal:** minor type annotation improvements ([e493aef](https://github.com/anthropics/anthropic-sdk-ruby/commit/e493aef841e1c86ef2954c24e029fd3719d5982d))
* **internal:** mostly README touch ups ([b29f388](https://github.com/anthropics/anthropic-sdk-ruby/commit/b29f3887bd12df092cd8398ac6fb82b327c7d2b1))
* **internal:** protect SSE parsing pipeline from broken UTF-8 characters ([74056ed](https://github.com/anthropics/anthropic-sdk-ruby/commit/74056edcb149d9237db1ef83f6afab46ce489689))
* **internal:** remove unnecessary `rbi/lib` folder ([f238fa8](https://github.com/anthropics/anthropic-sdk-ruby/commit/f238fa8af1c36616dfb87ee102165183684898a9))
* **internal:** version bump ([8478780](https://github.com/anthropics/anthropic-sdk-ruby/commit/8478780254d9ea6b489baccefe0b4a33c314e0c8))
* make internal types pretty print ([99c01e4](https://github.com/anthropics/anthropic-sdk-ruby/commit/99c01e43cceeebd97875bdfa8551352076dfb69f))
* make sorbet enums easier to read ([1909c6e](https://github.com/anthropics/anthropic-sdk-ruby/commit/1909c6ed7049fcf0d3b05a32318bd142f8116af7))
* migrate away from deprecated `JSON#fast_generate` ([80308a9](https://github.com/anthropics/anthropic-sdk-ruby/commit/80308a9b311a0a2b9ee1311fdebce93e0aa0427e))
* more accurate type annotations and aliases ([54c04df](https://github.com/anthropics/anthropic-sdk-ruby/commit/54c04df8f8f760aa9eed2466e1af1712a41f8c69))
* move bedrock and vertex under anthropic/helpers ([#574](https://github.com/anthropics/anthropic-sdk-ruby/issues/574)) ([c2f3554](https://github.com/anthropics/anthropic-sdk-ruby/commit/c2f355403be66637d615ff9e8f2f79f27eb35af8))
* re-export top level models under library namespace ([41a5161](https://github.com/anthropics/anthropic-sdk-ruby/commit/41a516134b3a9f4ac62d02a033369fee00162e36))
* refine `#inspect` and `#to_s` for model classes ([de00260](https://github.com/anthropics/anthropic-sdk-ruby/commit/de002609060018c1f61ec5ed84cc497b6a0ef7bb))
* remove Gemfile.lock during bootstrap ([7d671aa](https://github.com/anthropics/anthropic-sdk-ruby/commit/7d671aa814ff52569a8a372691a8964924a6e30c))
* reorganize type aliases ([94c0258](https://github.com/anthropics/anthropic-sdk-ruby/commit/94c0258dc85df0094da63365021f1301c5700a7a))
* revert ignoring Gemfile.lock ([47413aa](https://github.com/anthropics/anthropic-sdk-ruby/commit/47413aa7cae463b941b59f4b963b0d3d12eb60eb))
* show truncated parameter docs in yard ([679c27b](https://github.com/anthropics/anthropic-sdk-ruby/commit/679c27b578b746360f92e778c48c9e9bb105174c))
* simplify yard annotations by removing most `@!parse` directives ([5b23af5](https://github.com/anthropics/anthropic-sdk-ruby/commit/5b23af5a32f8317576e1f37e2685fead060956a6))
* update README with recommended editor plugins ([0c706bb](https://github.com/anthropics/anthropic-sdk-ruby/commit/0c706bbcc23d6affe8223cdf7ec06cc75a241859))
* use `@!method` instead of `@!parse` for virtual method type definitions ([2834dd6](https://github.com/anthropics/anthropic-sdk-ruby/commit/2834dd6f8bcb7ac7fbf2319c3ca948a8ecaa6c07))
* validate request option coercion correctness ([cd89ec5](https://github.com/anthropics/anthropic-sdk-ruby/commit/cd89ec570f37d602b594de786863e6d146d98833))


### Documentation

* fix misplaced coming soon snippet in README.md ([6979aae](https://github.com/anthropics/anthropic-sdk-ruby/commit/6979aae6105c9a26557e756f3a62963c59f9c742))
* illustrate environmental defaults for auth variables ([3f295d8](https://github.com/anthropics/anthropic-sdk-ruby/commit/3f295d8348e7e1c841b99911aa28e49a1b13a3cc))
* **readme:** fix typo ([6effd14](https://github.com/anthropics/anthropic-sdk-ruby/commit/6effd148a3510980e40ecada7b05dd4b856ef5e4))
* rewrite much of README.md for readability ([aaf7e8c](https://github.com/anthropics/anthropic-sdk-ruby/commit/aaf7e8c5ff69c1e209b7af078e3723418ec25b3c))
* update documentation links to be more uniform ([6b95412](https://github.com/anthropics/anthropic-sdk-ruby/commit/6b95412c1193c99bd7f1c701929e76a021f6e39e))

## 0.1.0-beta.6 (2025-04-11)

Full Changelog: [v0.1.0-beta.5...v0.1.0-beta.6](https://github.com/anthropics/anthropic-sdk-ruby/compare/v0.1.0-beta.5...v0.1.0-beta.6)

### Bug Fixes

* inaccuracies in the README.md ([9fa4a77](https://github.com/anthropics/anthropic-sdk-ruby/commit/9fa4a7772cfd01ec0c7d2ec20205740390984d27))
* outdated examples ([c82c0e3](https://github.com/anthropics/anthropic-sdk-ruby/commit/c82c0e3eb1cb9e56f6bb2ff7fbbdd98afae15bed))


### Chores

* fix lsp configuration file for local development ([2928009](https://github.com/anthropics/anthropic-sdk-ruby/commit/2928009aecdcf522fcf2d2f71e82eb4b72e4693a))
* **internal:** update readme with pinned issue thread ([4ef25a4](https://github.com/anthropics/anthropic-sdk-ruby/commit/4ef25a4c1a5a8e3a1a03daf6c614d6da6fd9acba))
* **internal:** version bump ([b12584c](https://github.com/anthropics/anthropic-sdk-ruby/commit/b12584c4f49946c81bc067339d9627ba8b32763b))

## 0.1.0-beta.5 (2025-04-09)

Full Changelog: [v0.1.0-beta.4...v0.1.0-beta.5](https://github.com/anthropics/anthropic-sdk-ruby/compare/v0.1.0-beta.4...v0.1.0-beta.5)

### Chores

* **internal:** reduce CI branch coverage ([52ba9ab](https://github.com/anthropics/anthropic-sdk-ruby/commit/52ba9ab8d17bd798fdfbdcdaeb7765500c6a35c6))
* **internal:** version bump ([5eed725](https://github.com/anthropics/anthropic-sdk-ruby/commit/5eed725fbe49fe86a7bf85331c40880a7f9ac3e7))

## 0.1.0-beta.4 (2025-04-09)

Full Changelog: [v0.1.0-beta.3...v0.1.0-beta.4](https://github.com/anthropics/anthropic-sdk-ruby/compare/v0.1.0-beta.3...v0.1.0-beta.4)

### Chores

* **internal:** version bump ([e539946](https://github.com/anthropics/anthropic-sdk-ruby/commit/e539946a885564f7197ae0f869d28d59095de410))

## 0.1.0-beta.3 (2025-04-09)

Full Changelog: [v0.1.0-beta.2...v0.1.0-beta.3](https://github.com/anthropics/anthropic-sdk-ruby/compare/v0.1.0-beta.2...v0.1.0-beta.3)

### Chores

* add release trigger to publish-gem.yml ([660d3a0](https://github.com/anthropics/anthropic-sdk-ruby/commit/660d3a04a4db23ffa900c8ed8c46abb65fb2a202))
* **internal:** version bump ([ff3effe](https://github.com/anthropics/anthropic-sdk-ruby/commit/ff3effe91c77f2f9adfca40f57031d4a7a01c4fb))

## 0.1.0-beta.2 (2025-04-09)

Full Changelog: [v0.1.0-alpha.1...v0.1.0-beta.2](https://github.com/anthropics/anthropic-sdk-ruby/compare/v0.1.0-alpha.1...v0.1.0-beta.2)

### Features

* **api:** manual updates ([#75](https://github.com/anthropics/anthropic-sdk-ruby/issues/75)) ([5a6b5cc](https://github.com/anthropics/anthropic-sdk-ruby/commit/5a6b5cc8d49083a7ebc28d48d9bb8d7c214c8a0a))
* use Pathname alongside raw IO handles for file uploads ([#68](https://github.com/anthropics/anthropic-sdk-ruby/issues/68)) ([a900382](https://github.com/anthropics/anthropic-sdk-ruby/commit/a9003825c9b4f377dba511f4d00aa0e834728f08))


### Bug Fixes

* **internal:** update release-please to use ruby strategy for README.md ([#73](https://github.com/anthropics/anthropic-sdk-ruby/issues/73)) ([f0466d1](https://github.com/anthropics/anthropic-sdk-ruby/commit/f0466d1b15f68d822df6bc73c6d9c80c7a330d4f))
* raise connection error for errors that result from HTTP transports ([#70](https://github.com/anthropics/anthropic-sdk-ruby/issues/70)) ([0885db3](https://github.com/anthropics/anthropic-sdk-ruby/commit/0885db3f4c0ec1b43e91231a8ed922ab9c4a428e))


### Chores

* add README docs for using solargraph when installing gem from git ([#67](https://github.com/anthropics/anthropic-sdk-ruby/issues/67)) ([bf8e537](https://github.com/anthropics/anthropic-sdk-ruby/commit/bf8e5371a291e1fe0b335e734a7208ff8b3d739c))
* ensure readme.md is bumped when release please updates versions ([#72](https://github.com/anthropics/anthropic-sdk-ruby/issues/72)) ([99323d0](https://github.com/anthropics/anthropic-sdk-ruby/commit/99323d08371ecc5b494fd0604619d5815410202f))
* **internal:** expand CI branch coverage ([#74](https://github.com/anthropics/anthropic-sdk-ruby/issues/74)) ([a058c31](https://github.com/anthropics/anthropic-sdk-ruby/commit/a058c31e98cd5920705380539f69222321d2a1b7))
* **internal:** version bump ([0d1f04a](https://github.com/anthropics/anthropic-sdk-ruby/commit/0d1f04a5ac2f8a323e3590d43bd7a6e550115fdc))
* loosen const and integer coercion rules ([#71](https://github.com/anthropics/anthropic-sdk-ruby/issues/71)) ([6fcb07c](https://github.com/anthropics/anthropic-sdk-ruby/commit/6fcb07c70a269a362afc6ead4b670ce2f8b03470))
* update readme sorbet example ([5fee7e7](https://github.com/anthropics/anthropic-sdk-ruby/commit/5fee7e7484ca3c7587137804cbafe1afabe49364))

## 0.1.0-alpha.1 (2025-04-08)

Full Changelog: [v0.0.1-alpha.0...v0.1.0-alpha.1](https://github.com/anthropics/anthropic-sdk-ruby/compare/v0.0.1-alpha.0...v0.1.0-alpha.1)

### ⚠ BREAKING CHANGES

* bump min supported ruby version to 3.1 (oldest non-EOL) ([#46](https://github.com/anthropics/anthropic-sdk-ruby/issues/46))
* remove top level type aliases to relocated classes ([#44](https://github.com/anthropics/anthropic-sdk-ruby/issues/44))
* use tagged enums in sorbet type definitions ([#5](https://github.com/anthropics/anthropic-sdk-ruby/issues/5))
* support `for item in stream` style iteration on `Stream`s ([#1](https://github.com/anthropics/anthropic-sdk-ruby/issues/1))
* encode objects in multipart encoding as JSON
* base page should be module instead of class
* breaking change - improved request options signatures
* breaking change: support const enums
* (breaking change) flatter error hierarchy

### Features

* ! (breaking change) introduce nesting for models under deeply nested resources ([f5e32b6](https://github.com/anthropics/anthropic-sdk-ruby/commit/f5e32b6890b4b97d6ef555565d63fd8a233fc0b1))
* ! (breaking change) pull path params not in the last position into the params argument ([0f8f0d3](https://github.com/anthropics/anthropic-sdk-ruby/commit/0f8f0d3b22c9f3efed74e3a7fe2fb1adb877ba87))
* (breaking change) flatter error hierarchy ([a825225](https://github.com/anthropics/anthropic-sdk-ruby/commit/a825225707d55f91176b903c363b5e76a7f1e906))
* add basic usage examples ([ecd4278](https://github.com/anthropics/anthropic-sdk-ruby/commit/ecd427858454f61628667499ecc8994e60f085ba))
* add deprecation notice to enum members and resources ([3782933](https://github.com/anthropics/anthropic-sdk-ruby/commit/3782933604daed0ac4b2072dedab212b722e23f0))
* add jsonl support ([aaf602d](https://github.com/anthropics/anthropic-sdk-ruby/commit/aaf602d1795a06a01bd1c849b6f8ca541676f5db))
* add reference links in yard ([#33](https://github.com/anthropics/anthropic-sdk-ruby/issues/33)) ([8bda0cb](https://github.com/anthropics/anthropic-sdk-ruby/commit/8bda0cb09407884f6b9a828845348d46cf1119d9))
* add SKIP_BREW env var to ./scripts/bootstrap ([59df81e](https://github.com/anthropics/anthropic-sdk-ruby/commit/59df81e0517dd658d4b885c87a88dec8f88603d4))
* allow all valid `JSON` types to be encoded ([#55](https://github.com/anthropics/anthropic-sdk-ruby/issues/55)) ([3dfe51b](https://github.com/anthropics/anthropic-sdk-ruby/commit/3dfe51b4832b47a36b22007c4480d75114f8dae1))
* **api:** add citations ([7fc3326](https://github.com/anthropics/anthropic-sdk-ruby/commit/7fc33265423046e2eb66c2623f84d788cf01068e))
* **api:** add claude-3.7 + support for thinking ([1c92c58](https://github.com/anthropics/anthropic-sdk-ruby/commit/1c92c583868b09a6c13ac02bfad5d7a92d0de1f7))
* **api:** add message batch delete endpoint ([ffc84eb](https://github.com/anthropics/anthropic-sdk-ruby/commit/ffc84eb557b65b7408c9f34aa66d5bc0fc55768e))
* **api:** add message batches api ([f8bef83](https://github.com/anthropics/anthropic-sdk-ruby/commit/f8bef83e309e6f54d29e4f00268dc344241f8032))
* **api:** add message token counting & PDFs support ([979744f](https://github.com/anthropics/anthropic-sdk-ruby/commit/979744f4b520a341ea1508e44e5b33f9362d1029))
* **api:** add new haiku model ([69c38f7](https://github.com/anthropics/anthropic-sdk-ruby/commit/69c38f74e4af30eff3d9bfd77a657b1e8a02f88e))
* **api:** add new model and `computer-use-2024-10-22` beta ([742f2a7](https://github.com/anthropics/anthropic-sdk-ruby/commit/742f2a78ee1b82457af4c7582033d87d9f38283f))
* **api:** add support for disabling tool calls ([06330df](https://github.com/anthropics/anthropic-sdk-ruby/commit/06330dffe22ab456bd075e3513b095ca5fe60605))
* **api:** add URL source blocks for images and PDFs ([8f6cc00](https://github.com/anthropics/anthropic-sdk-ruby/commit/8f6cc00894c42886de43c451595338b503f1ff44))
* **api:** extract ContentBlockDelta events into their own schemas ([#34](https://github.com/anthropics/anthropic-sdk-ruby/issues/34)) ([e5bbcc4](https://github.com/anthropics/anthropic-sdk-ruby/commit/e5bbcc45983bbdff009b9db9ff5b0d5ab6af2483))
* **api:** general availability updates ([a7111aa](https://github.com/anthropics/anthropic-sdk-ruby/commit/a7111aaa0f9e21b40278d7d2557ac2a81ca63ef6))
* **api:** manual updates ([236007c](https://github.com/anthropics/anthropic-sdk-ruby/commit/236007c1813c01b8b23c4d5265bded60598dc4ca))
* **api:** manual updates ([#40](https://github.com/anthropics/anthropic-sdk-ruby/issues/40)) ([54a5afd](https://github.com/anthropics/anthropic-sdk-ruby/commit/54a5afd80dd8edcdfb9e536d35a9d5a892c07e8b))
* **api:** manual updates ([#45](https://github.com/anthropics/anthropic-sdk-ruby/issues/45)) ([bfd23d7](https://github.com/anthropics/anthropic-sdk-ruby/commit/bfd23d79ed884676839762e836342da869f5e1e5))
* breaking change - improved request options signatures ([90fd7b0](https://github.com/anthropics/anthropic-sdk-ruby/commit/90fd7b001899800ffa717715ddcfaa3e3dcc7fc4))
* breaking change: support const enums ([b68ff43](https://github.com/anthropics/anthropic-sdk-ruby/commit/b68ff43484498d3715daa46da014a24f3a506442))
* bump min supported ruby version to 3.1 (oldest non-EOL) ([#46](https://github.com/anthropics/anthropic-sdk-ruby/issues/46)) ([360c3e3](https://github.com/anthropics/anthropic-sdk-ruby/commit/360c3e3a5fd455fd7c2217173b685503331e8aeb))
* bundle typing manifests with gem release ([cc7ce7e](https://github.com/anthropics/anthropic-sdk-ruby/commit/cc7ce7ef3f3fca39a8766f8c8b141f73c8118aaa))
* **client:** configurable timeouts ([3907f0b](https://github.com/anthropics/anthropic-sdk-ruby/commit/3907f0b22be2fc9eac8f61482046f0d8800cf624))
* **client:** improved .inspect output ([20b9526](https://github.com/anthropics/anthropic-sdk-ruby/commit/20b9526bb8503d9692753950650fefb455df8a92))
* **client:** send `X-Stainless-Read-Timeout` header ([8077201](https://github.com/anthropics/anthropic-sdk-ruby/commit/80772011e1b01b871bf1f35e21d83155ee917f76))
* **client:** support results endpoint ([84aee14](https://github.com/anthropics/anthropic-sdk-ruby/commit/84aee14d4da446e19a937757b3090b6508284a00))
* **client:** support rightward assignment ([037d377](https://github.com/anthropics/anthropic-sdk-ruby/commit/037d377178c216c7284b7a808a5bf6a683040450))
* consistently accept `AnyHash` types in parameter positions in sorbet ([#10](https://github.com/anthropics/anthropic-sdk-ruby/issues/10)) ([5b87e3a](https://github.com/anthropics/anthropic-sdk-ruby/commit/5b87e3a45085ce9564852411ff6bd9a00f2f680f))
* elide anonymous enums into unions ([cda05e9](https://github.com/anthropics/anthropic-sdk-ruby/commit/cda05e9aa0dd0484a45b4694735db558618843b0))
* enable type annotations ([8efbf84](https://github.com/anthropics/anthropic-sdk-ruby/commit/8efbf84e789cd434a3d6e32b4d4e629983b3c28b))
* escape path params ([7d95a65](https://github.com/anthropics/anthropic-sdk-ruby/commit/7d95a6551ae2af350b2aad5308e58db95e530751))
* escape path params ([20323f4](https://github.com/anthropics/anthropic-sdk-ruby/commit/20323f4dcb37aa8686eccd8d4ab2350172c8c8bd))
* examples for working with discriminated unions ([815f6f1](https://github.com/anthropics/anthropic-sdk-ruby/commit/815f6f11698e10950dc2115b1de288dc3d4a8f65))
* exercise connection pool in tests ([4758f2f](https://github.com/anthropics/anthropic-sdk-ruby/commit/4758f2f69bfbf8491b76f491bde6fa4f24a671e7))
* explicitly mark more internal methods with `private` ([c3e2c09](https://github.com/anthropics/anthropic-sdk-ruby/commit/c3e2c09d295b6ce365ec3a0311f86e5e2ba57f47))
* fix `to_enum` and `enum_for` built-ins for pagination classes ([1e8f0d7](https://github.com/anthropics/anthropic-sdk-ruby/commit/1e8f0d72e00907060b9df8f5f490754ff2f42218))
* generate enum examples ([6707fde](https://github.com/anthropics/anthropic-sdk-ruby/commit/6707fdea9040664f1010794aaf86b2b21bf6f414))
* generate params classes ([b63d653](https://github.com/anthropics/anthropic-sdk-ruby/commit/b63d6536fd5dd18d6383773e1b3453bfe15e0a23))
* generate some omitted class names in doc comments ([cf3d9cd](https://github.com/anthropics/anthropic-sdk-ruby/commit/cf3d9cd398495f253ce1421861ed5f37c97e36f0))
* implement `to_json` for base model ([#39](https://github.com/anthropics/anthropic-sdk-ruby/issues/39)) ([2b8090e](https://github.com/anthropics/anthropic-sdk-ruby/commit/2b8090eae10fd136f98f3221d5908656b9b40693))
* implement subsumption operator for base classes ([83e9ed4](https://github.com/anthropics/anthropic-sdk-ruby/commit/83e9ed4201cdc3f0ead4f522bbcc6e54705d9557))
* implement unions ([ede8afc](https://github.com/anthropics/anthropic-sdk-ruby/commit/ede8afc02bd630c4b87047400e1e7577ce14503c))
* implement unions ([7079e3b](https://github.com/anthropics/anthropic-sdk-ruby/commit/7079e3b7ee61fc09f8a6880b3932dd4c6901d5d4))
* improve `ArrayOf` DSL to use `:[]` instead of `.new` ([8f1a061](https://github.com/anthropics/anthropic-sdk-ruby/commit/8f1a06136c031fb71d5d17d7943f2cb060513f42))
* improve interface readability, especially in `*.rbi` ([5db7d5c](https://github.com/anthropics/anthropic-sdk-ruby/commit/5db7d5c21a6e7225f4c0fecdd7d624c360947823))
* improve sorbet attribute signatures ([3d137b9](https://github.com/anthropics/anthropic-sdk-ruby/commit/3d137b9241e491fdb2d260080db7364774652c72))
* inline sorbet type aliases ([7219236](https://github.com/anthropics/anthropic-sdk-ruby/commit/7219236159271fa797f92c91b3b563ae5eb204b5))
* **internal:** converter interface should recurse without schema ([#24](https://github.com/anthropics/anthropic-sdk-ruby/issues/24)) ([0d86d2b](https://github.com/anthropics/anthropic-sdk-ruby/commit/0d86d2bc685322f794db6f1d07e66a0e970d9049))
* **internal:** modified tests for thread and fiber safety ([e4d8d96](https://github.com/anthropics/anthropic-sdk-ruby/commit/e4d8d96649c891c8d232cb26fad9398aac94d725))
* isolate platform headers ([52ab4f8](https://github.com/anthropics/anthropic-sdk-ruby/commit/52ab4f8415472508b6e34e9faab54387e150b90c))
* link response models to their methods in yard doc ([#36](https://github.com/anthropics/anthropic-sdk-ruby/issues/36)) ([25b5673](https://github.com/anthropics/anthropic-sdk-ruby/commit/25b5673b479eb282d8972f19a3745d043518403f))
* make `build_request` overridable ([29e3135](https://github.com/anthropics/anthropic-sdk-ruby/commit/29e313539d6227c9e3a11236fc2fbebeddf1bc3d))
* make enum classes thread safe ([203ea8e](https://github.com/anthropics/anthropic-sdk-ruby/commit/203ea8ef2e94df101ed3f451c16e6dc969fe5e77))
* modernize sdk internals ([63e1284](https://github.com/anthropics/anthropic-sdk-ruby/commit/63e1284ece645a08e2d692440204d1ea118f2244))
* more consistent ArrayOf and HashOf DSL with re: lambda usage ([bd9c771](https://github.com/anthropics/anthropic-sdk-ruby/commit/bd9c771e4885f5fed1d5a143e4321c3738ef8f32))
* more consistent ArrayOf and HashOf DSL with re: lambda usage ([ae072d7](https://github.com/anthropics/anthropic-sdk-ruby/commit/ae072d7ea84e706b7526b3f22fac55eb6e31ac2d))
* prevent tapioca from introspecting the gem internals ([#9](https://github.com/anthropics/anthropic-sdk-ruby/issues/9)) ([3d7f0a8](https://github.com/anthropics/anthropic-sdk-ruby/commit/3d7f0a8ca9700bc20c894567c0652dfebc95e590))
* rb: render kwargs in constructors ([67e0961](https://github.com/anthropics/anthropic-sdk-ruby/commit/67e0961aa1cf5c9b84aa376f8a0c8d2609e3eda6))
* remove top level type aliases to relocated classes ([#44](https://github.com/anthropics/anthropic-sdk-ruby/issues/44)) ([41cbf0b](https://github.com/anthropics/anthropic-sdk-ruby/commit/41cbf0b7e05bf87a574bf79c617309757f5d818a))
* rename fields when they collide with ruby internals ([67f68dc](https://github.com/anthropics/anthropic-sdk-ruby/commit/67f68dc59e2e0f58061ce2afb4a320c0d65a7eba))
* render yard docs with hash and nil? info ([5626317](https://github.com/anthropics/anthropic-sdk-ruby/commit/56263177532d4bccc8229d051ea05ed1fe682e6c))
* ruby add nilability annotations ([8a7bf3e](https://github.com/anthropics/anthropic-sdk-ruby/commit/8a7bf3e18085a4b3345ea2aac3bb210f9e8656c6))
* run rubocop in multiple processes when formatting ([0291b49](https://github.com/anthropics/anthropic-sdk-ruby/commit/0291b49a288d313b85c2c21c157f42c1b42701a5))
* seal private constructors ([bf74451](https://github.com/anthropics/anthropic-sdk-ruby/commit/bf74451cc475989c3338b2d8198650c78162e8d6))
* support `for item in stream` style iteration on `Stream`s ([#1](https://github.com/anthropics/anthropic-sdk-ruby/issues/1)) ([404600c](https://github.com/anthropics/anthropic-sdk-ruby/commit/404600caa127d8db3d3b2c27a1283122f48f69c4))
* support client level methods ([b190c00](https://github.com/anthropics/anthropic-sdk-ruby/commit/b190c009c19d5279276ae04db80ead48c26bd624))
* support jsonl uploads ([b1c36cf](https://github.com/anthropics/anthropic-sdk-ruby/commit/b1c36cf854cf87cc2abd6121541175ee37aba12a))
* support overlapping HTTP requests in same Fiber ([8884a36](https://github.com/anthropics/anthropic-sdk-ruby/commit/8884a36938be24f84e2dc839f61668f7da0b9dfb))
* support query, header, and body params that have identical names ([#54](https://github.com/anthropics/anthropic-sdk-ruby/issues/54)) ([0a47d58](https://github.com/anthropics/anthropic-sdk-ruby/commit/0a47d58d360b6b42f9fb397cee22bae32d52bb70))
* support solargraph generics ([#49](https://github.com/anthropics/anthropic-sdk-ruby/issues/49)) ([e2f8051](https://github.com/anthropics/anthropic-sdk-ruby/commit/e2f8051311e2ed5dde2f99a88bfcdf8ee5be7e01))
* support streaming uploads ([54cd6e7](https://github.com/anthropics/anthropic-sdk-ruby/commit/54cd6e739e6154fd3f8a366dbf755ecc800724bc))
* switch to yard `@!parse` directive for init signatures instead of dummy methods ([30e430a](https://github.com/anthropics/anthropic-sdk-ruby/commit/30e430a1891c263932a353cac9f4385a1f21e773))
* unify param & return types in yard ([5c33a30](https://github.com/anthropics/anthropic-sdk-ruby/commit/5c33a3048ffb561f7f90a5be66373bd58586cd9e))
* use pattern matching in parsing pagination responses ([132f23a](https://github.com/anthropics/anthropic-sdk-ruby/commit/132f23a2c56155d618c20eca7accb4abf85e39a2))
* use tagged enums in sorbet type definitions ([#5](https://github.com/anthropics/anthropic-sdk-ruby/issues/5)) ([ebdf7bc](https://github.com/anthropics/anthropic-sdk-ruby/commit/ebdf7bc2e14c9e29287ae85de541fde54f6b22c8))


### Bug Fixes

* base client type annotations ([1514045](https://github.com/anthropics/anthropic-sdk-ruby/commit/15140450700479fb0aa738768cdcb4fbb41fc525))
* base page should be module instead of class ([b95df92](https://github.com/anthropics/anthropic-sdk-ruby/commit/b95df92d0fb45ae6f85c5d509c5bbc7da9eaffaf))
* **beta:** merge betas param with the default value ([c16fa7c](https://github.com/anthropics/anthropic-sdk-ruby/commit/c16fa7c64da11469705caa1bc831f385e3d96486))
* **beta:** merge betas param with the default value ([217f24b](https://github.com/anthropics/anthropic-sdk-ruby/commit/217f24bd034281d52a45b7fa8391a4207f2eec96))
* better support header parameters ([f6fa0d5](https://github.com/anthropics/anthropic-sdk-ruby/commit/f6fa0d5d1056e37c9a8988619a500f3e4fb29838))
* **client:** deduplicate stop reason type ([#18](https://github.com/anthropics/anthropic-sdk-ruby/issues/18)) ([2688c3b](https://github.com/anthropics/anthropic-sdk-ruby/commit/2688c3bbfec6365057ac01cb01efee377b0dc53f))
* **client:** point accessors to the correct keys ([7f4152d](https://github.com/anthropics/anthropic-sdk-ruby/commit/7f4152d13445a044bd4bb1c2301adc6be16cd61f))
* **client:** various items, including keying connection pool by origin, not host ([ec36fe1](https://github.com/anthropics/anthropic-sdk-ruby/commit/ec36fe126bf160d285c0c4f0ccda134ff7e87fc1))
* converter now rejects unexpected arguments correctly ([7a4e479](https://github.com/anthropics/anthropic-sdk-ruby/commit/7a4e479d298bcc2243d159a8c23ffc2607944fbc))
* converter should transform stringio into string where applicable ([#57](https://github.com/anthropics/anthropic-sdk-ruby/issues/57)) ([f295fc0](https://github.com/anthropics/anthropic-sdk-ruby/commit/f295fc03d5718209ff5e77d84906ae71b3676a3a))
* correctly annotate nil values in yard ([b2a17dc](https://github.com/anthropics/anthropic-sdk-ruby/commit/b2a17dc2e586ca85525bb05418664a5e4fc40bd2))
* correctly geneate array and map schemas with models ([1943720](https://github.com/anthropics/anthropic-sdk-ruby/commit/194372003c37f9a22975f4a0c780afbecdee4438))
* correctly mark optional arrays and hashes as nullable ([c189028](https://github.com/anthropics/anthropic-sdk-ruby/commit/c1890281149d1afae26917e4be142c87946012c8))
* correctly mark some error values as optional ([e49c40b](https://github.com/anthropics/anthropic-sdk-ruby/commit/e49c40ba9a4db9226d179bc9ce419a017e27fe3f))
* encode objects in multipart encoding as JSON ([5474b7c](https://github.com/anthropics/anthropic-sdk-ruby/commit/5474b7cd63526f19f83fa240bc800056d42a4360))
* enums should only coerce matching symbols into strings ([4d61b49](https://github.com/anthropics/anthropic-sdk-ruby/commit/4d61b49f895392832daa8a015df58568f1686a13))
* error classes did not call `.to_s` on error uri ([3ac9239](https://github.com/anthropics/anthropic-sdk-ruby/commit/3ac92395e1de0f40d6ca30957a176f153b6d2daf))
* exclude duplicate streaming determinant fields ([db212db](https://github.com/anthropics/anthropic-sdk-ruby/commit/db212dbcd10b70f899f890c58c15aa8f677c5676))
* fix union variant duplication ([2e32e31](https://github.com/anthropics/anthropic-sdk-ruby/commit/2e32e3181cfd76314185de62589499c8dbdcf8fa))
* pages should be able to accept non-converter models ([#13](https://github.com/anthropics/anthropic-sdk-ruby/issues/13)) ([7f3f1b9](https://github.com/anthropics/anthropic-sdk-ruby/commit/7f3f1b91293e679e0ce527747d9f146dbae33a58))
* path interpolation template strings ([#32](https://github.com/anthropics/anthropic-sdk-ruby/issues/32)) ([04f7783](https://github.com/anthropics/anthropic-sdk-ruby/commit/04f7783acce776833722c05abb10635bf827cbf7))
* pre-release version string should match ruby, not semver conventions ([#48](https://github.com/anthropics/anthropic-sdk-ruby/issues/48)) ([872c0b0](https://github.com/anthropics/anthropic-sdk-ruby/commit/872c0b0421903354f14eb89bbc59fe923430528d))
* rectify a mistake where wrong lines were chosen during rebase ([b94b0d0](https://github.com/anthropics/anthropic-sdk-ruby/commit/b94b0d07ee177cc95afb98093f9d3fcc12f3c0b3))
* remove unnecessary indirection for some ArrayOf and HashOf types ([51ee769](https://github.com/anthropics/anthropic-sdk-ruby/commit/51ee76983abf2bac28fb139f5c1638909f23e92f))
* resolve tapioca derived sorbet errors ([#4](https://github.com/anthropics/anthropic-sdk-ruby/issues/4)) ([3b99fb9](https://github.com/anthropics/anthropic-sdk-ruby/commit/3b99fb9921a61c98b215d407be2033be9e783c4c))
* restore accidently removed optional dependencies ([f749376](https://github.com/anthropics/anthropic-sdk-ruby/commit/f74937681f7c724974c74bc4aca503495dbef326))
* run bundle install before publishing ruby gems ([ff4c067](https://github.com/anthropics/anthropic-sdk-ruby/commit/ff4c0674a5ef8d6658b015e52b4a02edf3e1004b))
* sorbet request method signatures should support default values ([004072a](https://github.com/anthropics/anthropic-sdk-ruby/commit/004072a79bc916503885e919f0c196393c6989c6))
* ssl timeout not required when TCP socket open timeout specified ([a032e01](https://github.com/anthropics/anthropic-sdk-ruby/commit/a032e015c2cca5283aa33a98bda34950c8ccc7d2))
* switch to github compatible markdown engine ([#29](https://github.com/anthropics/anthropic-sdk-ruby/issues/29)) ([009c43d](https://github.com/anthropics/anthropic-sdk-ruby/commit/009c43d8c47b18c56193d24354b041bbcf736dbe))
* temporarily run CI without bundler cache ([82f8fe0](https://github.com/anthropics/anthropic-sdk-ruby/commit/82f8fe0a4b73bfb54b23db179da9353f8daa137f))
* **type signature:** remove extraneous `params` from resource methods ([46f31db](https://github.com/anthropics/anthropic-sdk-ruby/commit/46f31db2d528096f6a4e2c95890c6dc1e364ea7c))
* **types:** add missing token-counting-2024-11-01 ([6fae646](https://github.com/anthropics/anthropic-sdk-ruby/commit/6fae6460a3e83a0683e3182cc90085eb39681a26))
* **types:** correct claude-3-5-haiku-20241022 name ([67ef9e8](https://github.com/anthropics/anthropic-sdk-ruby/commit/67ef9e81c38683180cfc570a41921b4e9390a911))
* **types:** remove anthropic-instant-1.2 model ([b09f15f](https://github.com/anthropics/anthropic-sdk-ruby/commit/b09f15f86879bc710a8fc37d484dbfd089cb6eb5))
* update outdated examples ([b3668b7](https://github.com/anthropics/anthropic-sdk-ruby/commit/b3668b7fcb3c80c17d21127154d05dc0569e8517))
* yard example tag formatting ([#7](https://github.com/anthropics/anthropic-sdk-ruby/issues/7)) ([13c0a7d](https://github.com/anthropics/anthropic-sdk-ruby/commit/13c0a7daa1b3fa8a6fe6780a55e991750e21c2ec))


### Chores

* `BaseModel` fields that are `BaseModel` typed should also accept `Hash` ([#6](https://github.com/anthropics/anthropic-sdk-ruby/issues/6)) ([29bb24a](https://github.com/anthropics/anthropic-sdk-ruby/commit/29bb24a5a24e61dd3d2089e9389744922ef99506))
* accept `BaseClient` where `Client` were accepted ([ee8dc80](https://github.com/anthropics/anthropic-sdk-ruby/commit/ee8dc80005908f785510b33762436e9677300880))
* add `sorbet` section to README ([e86eeb4](https://github.com/anthropics/anthropic-sdk-ruby/commit/e86eeb48f752f09a66e2fb4dc6fe594790dc51cd))
* add hash of OpenAPI spec/config inputs to .stats.yml ([#17](https://github.com/anthropics/anthropic-sdk-ruby/issues/17)) ([a217e5a](https://github.com/anthropics/anthropic-sdk-ruby/commit/a217e5aaa1d33ed3f01f50bdf3d9ca37fbd34d47))
* add more examples to README.md ([a66b0be](https://github.com/anthropics/anthropic-sdk-ruby/commit/a66b0be1761825b1a3dcd3f870f20d4c2492e7d2))
* add more private yard doc annotations ([1fbbf09](https://github.com/anthropics/anthropic-sdk-ruby/commit/1fbbf098c85efa67c777ffd7e7ca70eaf1e3f5e3))
* add most doc strings to rbi type definitions ([4b4eb5d](https://github.com/anthropics/anthropic-sdk-ruby/commit/4b4eb5d79ccdb9ab6dec3f54949b797967537818))
* add stub methods for higher level stream helpers ([4d86623](https://github.com/anthropics/anthropic-sdk-ruby/commit/4d8662300256d9c995be88d9f41a2fdae364f0f3))
* add type annotations for enum and union member listing methods ([#8](https://github.com/anthropics/anthropic-sdk-ruby/issues/8)) ([e26a2b4](https://github.com/anthropics/anthropic-sdk-ruby/commit/e26a2b499a5bb7de4fa4ff5e2627179bd8e0bccd))
* add type annotations for requester ([4c4001d](https://github.com/anthropics/anthropic-sdk-ruby/commit/4c4001d5b0ba44469719f2823cc48d44a51a5df5))
* adjust method param class position in yard doc for convenience ([d4799c9](https://github.com/anthropics/anthropic-sdk-ruby/commit/d4799c923a6949b40fdb5f06ad59ad827b7682df))
* adjust whitespace in comments ([545f35f](https://github.com/anthropics/anthropic-sdk-ruby/commit/545f35f993bec8f63a7557fd13c78d2aee88c5ac))
* always fold up method bodies in sorbet type definitions ([#61](https://github.com/anthropics/anthropic-sdk-ruby/issues/61)) ([b77b1a7](https://github.com/anthropics/anthropic-sdk-ruby/commit/b77b1a73101e793309f496e4b53d28d017146da9))
* **api:** add title ([b82e233](https://github.com/anthropics/anthropic-sdk-ruby/commit/b82e2336c27fa8ee9984a83e51ed6a3da765ac31))
* **api:** update openapi spec url ([2fab4c1](https://github.com/anthropics/anthropic-sdk-ruby/commit/2fab4c1d7768b2057f306fde3399638b23ab6544))
* **api:** update spec version ([90e3e26](https://github.com/anthropics/anthropic-sdk-ruby/commit/90e3e26ee15715739f04feb98f92d1cf748a4801))
* **api:** update spec version ([a7f4b77](https://github.com/anthropics/anthropic-sdk-ruby/commit/a7f4b7763091c10ce3fdf243309aa75069e5aedb))
* attempt to clean up underlying transport when streams are GC'd ([#66](https://github.com/anthropics/anthropic-sdk-ruby/issues/66)) ([f562b62](https://github.com/anthropics/anthropic-sdk-ruby/commit/f562b6240c6d775cc054e6668830fd0d0aa1fa3a))
* be consistent and use lower case headers everywhere ([359050a](https://github.com/anthropics/anthropic-sdk-ruby/commit/359050a4a639c15c9d549924a500b60e7f5826b1))
* bump lockfile ([44d371d](https://github.com/anthropics/anthropic-sdk-ruby/commit/44d371dd9ad95d8620c0f0e1d09bafff123e12c6))
* bump lockfile ([c7b4556](https://github.com/anthropics/anthropic-sdk-ruby/commit/c7b455617080dcbf1c000efc1fba3df43ff614bb))
* bump sorbet ([796e654](https://github.com/anthropics/anthropic-sdk-ruby/commit/796e65499903e1ba89e11b813157e7d7f977cf2e))
* clamp timeout to range of positive floats ([042cdbb](https://github.com/anthropics/anthropic-sdk-ruby/commit/042cdbb6f577e4c59dbefc59e8218b5ce113bdc9))
* clean up client tests ([ca6fefb](https://github.com/anthropics/anthropic-sdk-ruby/commit/ca6fefbd2afb24362d15a8948ab69d7b3bb6e9ff))
* **client:** ensure streaming methods are suffixed with `_streaming` ([#43](https://github.com/anthropics/anthropic-sdk-ruby/issues/43)) ([875abed](https://github.com/anthropics/anthropic-sdk-ruby/commit/875abed8a8e7d356a6218fa1086df55e94e8f2e8))
* **client:** extract out client agnostic code into utils ([9c6e7e6](https://github.com/anthropics/anthropic-sdk-ruby/commit/9c6e7e615fbba8676ed2d89ac4c5ddb1fae36efd))
* **client:** refactor to use RFC3986_PARSER for URL handling ([702735e](https://github.com/anthropics/anthropic-sdk-ruby/commit/702735e13fffe8ce79fa2fcd5214c6212f2c4ffb))
* consolidate imports ([1acdd2b](https://github.com/anthropics/anthropic-sdk-ruby/commit/1acdd2b1d6e3b51c169f17ce102d3f1718c93822))
* demonstrate how to make undocumented requests in README ([#47](https://github.com/anthropics/anthropic-sdk-ruby/issues/47)) ([48bb3df](https://github.com/anthropics/anthropic-sdk-ruby/commit/48bb3df6d82f6bee69c298af39d5eb710907cdde))
* disable dangerous rubocop auto correct rule ([#15](https://github.com/anthropics/anthropic-sdk-ruby/issues/15)) ([4e2c7b1](https://github.com/anthropics/anthropic-sdk-ruby/commit/4e2c7b11b48827c2dddbeed3e2119ab1391e7d22))
* do not git ignore `bin/` ([c4c8a4b](https://github.com/anthropics/anthropic-sdk-ruby/commit/c4c8a4bcd6e00c98066ab07c6300f84cf5d979df))
* do not label modules as abstract ([a662c5a](https://github.com/anthropics/anthropic-sdk-ruby/commit/a662c5a2bd2a0bc546d76d9710fdbef4c324474c))
* do not use literals for version in type definitions ([#50](https://github.com/anthropics/anthropic-sdk-ruby/issues/50)) ([5248f18](https://github.com/anthropics/anthropic-sdk-ruby/commit/5248f1865a098790f8553618e008f04fa779d8d8))
* **docs:** updates ([215c716](https://github.com/anthropics/anthropic-sdk-ruby/commit/215c716c41714aad1649c3e8c074ae8cedda053a))
* document LSP support in read me ([#53](https://github.com/anthropics/anthropic-sdk-ruby/issues/53)) ([c1141ae](https://github.com/anthropics/anthropic-sdk-ruby/commit/c1141ae7ad75a26b56f0193302209452b18a5ff6))
* document union variants in yard doc ([6d46142](https://github.com/anthropics/anthropic-sdk-ruby/commit/6d4614204d5bfe5c2bbe6b5079c1afc35c50db9c))
* easier to read examples in README.md ([#64](https://github.com/anthropics/anthropic-sdk-ruby/issues/64)) ([d33a5d4](https://github.com/anthropics/anthropic-sdk-ruby/commit/d33a5d4f8aa6491778617b243f699d641db0098d))
* enable full pagination tests ([0461ff1](https://github.com/anthropics/anthropic-sdk-ruby/commit/0461ff1c622d4a749e697ce86867237bc3a8de02))
* ensure doc strings for rbi method arguments ([7e1c01e](https://github.com/anthropics/anthropic-sdk-ruby/commit/7e1c01ede9b18b0cfe18e6f42722b23c8246538a))
* error fields are now mutable in keeping with rest of SDK ([7e05b0a](https://github.com/anthropics/anthropic-sdk-ruby/commit/7e05b0aa0c09927260e59338f3fd47133518ef63))
* extract error classes into own module ([#41](https://github.com/anthropics/anthropic-sdk-ruby/issues/41)) ([bd071ab](https://github.com/anthropics/anthropic-sdk-ruby/commit/bd071ab57962aba3ecc3eb73459c7d04d218c687))
* fix a yard doc comment ([9ba259f](https://github.com/anthropics/anthropic-sdk-ruby/commit/9ba259f38d13765edc44f2a502022a96b5100aa2))
* fix misc rubocop errors ([#30](https://github.com/anthropics/anthropic-sdk-ruby/issues/30)) ([da01798](https://github.com/anthropics/anthropic-sdk-ruby/commit/da01798506fd1c8873d5331fc149c5c31125b755))
* formatting change for `*.rbi` files ([465bf0b](https://github.com/anthropics/anthropic-sdk-ruby/commit/465bf0b65bfd05d01b01f3bbaf45070ae80c12cc))
* formatting consistency update ([e1845c3](https://github.com/anthropics/anthropic-sdk-ruby/commit/e1845c338d966ab5cd9254b9ab1988875a3d96bb))
* fully qualify `Array` and `Hash` in rbs files to avoid collisions ([ed20454](https://github.com/anthropics/anthropic-sdk-ruby/commit/ed204542c7414452d58c6e88e0422351f80cbd2b))
* fully qualify class name for inheritance ([780ccfe](https://github.com/anthropics/anthropic-sdk-ruby/commit/780ccfecae00c632bb678726ce9fe5a3b97f3d01))
* fused enum should use faster internal iteration by default ([9b8f6b6](https://github.com/anthropics/anthropic-sdk-ruby/commit/9b8f6b6f924dd351d0b69bad380036cbb6d9084e))
* generate better supported rbi signatures ([b3d1d0f](https://github.com/anthropics/anthropic-sdk-ruby/commit/b3d1d0f2a492ce820bb24f2a923be2dc5969ddf2))
* generate params class initializers ([b6ade22](https://github.com/anthropics/anthropic-sdk-ruby/commit/b6ade22118bffcf1b51f098ffe6410daa02ff83f))
* generate yard docs on page classes ([633147d](https://github.com/anthropics/anthropic-sdk-ruby/commit/633147d2f482e15bc16f61ef77c9fd9249d23b31))
* improve doc comment readability ([7926d77](https://github.com/anthropics/anthropic-sdk-ruby/commit/7926d77e8205b8cb81f3115eb330634a0723f83f))
* improve doc comment readability ([c390289](https://github.com/anthropics/anthropic-sdk-ruby/commit/c390289347c64d51b9f8abcd0dace801b1d63bf2))
* improve documentation ([999b642](https://github.com/anthropics/anthropic-sdk-ruby/commit/999b642a7a086e652ee50783ee46fd10ec7bbd0a))
* improve rbi typedef for page classes ([c15f0f9](https://github.com/anthropics/anthropic-sdk-ruby/commit/c15f0f9c3bf1aa5af6d055ba8aa1acbeb0a2fb50))
* improve uri interpolation internals ([dc68ceb](https://github.com/anthropics/anthropic-sdk-ruby/commit/dc68cebaee5b7c4bbc02214559c96b563bfccfa2))
* improve yard doc folding and reduce repetition ([fc89d13](https://github.com/anthropics/anthropic-sdk-ruby/commit/fc89d13a94cd9940482a905c620fb87424fc34dd))
* improve yard docs readability ([#35](https://github.com/anthropics/anthropic-sdk-ruby/issues/35)) ([9f938ae](https://github.com/anthropics/anthropic-sdk-ruby/commit/9f938aee6c682f4d6f5d22a0541b2d0fda03870a))
* **internal:** add back release workflow ([f96d786](https://github.com/anthropics/anthropic-sdk-ruby/commit/f96d7866a0ca6b1978450f6d6800d8ab050e7ffc))
* **internal:** add utils methods for parsing SSE ([4384987](https://github.com/anthropics/anthropic-sdk-ruby/commit/4384987f369ce97881433630ba79759f616a223f))
* **internal:** bump dependencies ([b8d2f75](https://github.com/anthropics/anthropic-sdk-ruby/commit/b8d2f75ae9d4830633e58c4fa71045f743e8ca66))
* **internal:** bump dependencies ([992a146](https://github.com/anthropics/anthropic-sdk-ruby/commit/992a146f76e9f3b304aebddd7650348c03eb69ce))
* **internal:** bump dependencies ([fd5d65f](https://github.com/anthropics/anthropic-sdk-ruby/commit/fd5d65f8ba819b5d60af587b702df616d11befee))
* **internal:** formatting ([a44a2cf](https://github.com/anthropics/anthropic-sdk-ruby/commit/a44a2cfaae3d4ded594560d8f745b086e52fd0ae))
* **internal:** group related utils together ([cf14545](https://github.com/anthropics/anthropic-sdk-ruby/commit/cf145453ec75dc7ce7158173540e4a584f66277a))
* **internal:** improve sdk internal docs / types ([8e10e1e](https://github.com/anthropics/anthropic-sdk-ruby/commit/8e10e1e53cca77f8467e7fda059c61bba7c21a18))
* **internal:** minor refactoring of utils ([#23](https://github.com/anthropics/anthropic-sdk-ruby/issues/23)) ([ebb85fe](https://github.com/anthropics/anthropic-sdk-ruby/commit/ebb85fe8b8764c09be4c24325ebfafc8050dffc8))
* **internal:** misc small improvements ([#58](https://github.com/anthropics/anthropic-sdk-ruby/issues/58)) ([f888187](https://github.com/anthropics/anthropic-sdk-ruby/commit/f888187862639e9869e9333668c95446e1550663))
* **internal:** more concise handling of parameter naming conflicts ([#63](https://github.com/anthropics/anthropic-sdk-ruby/issues/63)) ([4a573cd](https://github.com/anthropics/anthropic-sdk-ruby/commit/4a573cd6c5926ac4e92ab8aa48a2ad3d09ba06bb))
* **internal:** prune unused `extern` references ([6ba7331](https://github.com/anthropics/anthropic-sdk-ruby/commit/6ba73310ec87d18cfdb8a64ebdb7cafe57beba10))
* **internal:** refactor request stack ([af9c6fa](https://github.com/anthropics/anthropic-sdk-ruby/commit/af9c6fa698e10e249f286dd9d166a7d28c407446))
* **internal:** remove CI condition ([#22](https://github.com/anthropics/anthropic-sdk-ruby/issues/22)) ([b89b4e3](https://github.com/anthropics/anthropic-sdk-ruby/commit/b89b4e3d6cd7b402affe0c0ed545be95675422fd))
* **internal:** remove extra empty newlines ([2b8f3f9](https://github.com/anthropics/anthropic-sdk-ruby/commit/2b8f3f94b3b3b30a5dbd7064a91b67c650bb2d5a))
* **internal:** reorder model constants ([aee0601](https://github.com/anthropics/anthropic-sdk-ruby/commit/aee0601a7410743d0424cf33da6804e7cf0b036d))
* **internal:** rubocop rules ([#60](https://github.com/anthropics/anthropic-sdk-ruby/issues/60)) ([032f3e7](https://github.com/anthropics/anthropic-sdk-ruby/commit/032f3e7442fca2d6ca4301220c02e28023e2341a))
* **internal:** run rubocop linter in parallel ([#59](https://github.com/anthropics/anthropic-sdk-ruby/issues/59)) ([70c29d1](https://github.com/anthropics/anthropic-sdk-ruby/commit/70c29d1f6c9eb08357a4d37dec89bb80165013ad))
* **internal:** update config ([#21](https://github.com/anthropics/anthropic-sdk-ruby/issues/21)) ([6407fd1](https://github.com/anthropics/anthropic-sdk-ruby/commit/6407fd1a961209c62fb676942d64ccfc1e87f06f))
* **internal:** update dependencies ([e7d6f17](https://github.com/anthropics/anthropic-sdk-ruby/commit/e7d6f17c083f0e73f59e24b7dc8d5a7254cab574))
* **internal:** update dependencies ([5372f72](https://github.com/anthropics/anthropic-sdk-ruby/commit/5372f721c6324b9fc6760d13c9bd17249beaac3d))
* **internal:** update lock file ([35393a0](https://github.com/anthropics/anthropic-sdk-ruby/commit/35393a0e9e31b1f027874cbad0931c5dee797f7d))
* **internal:** update lock file ([7f320b2](https://github.com/anthropics/anthropic-sdk-ruby/commit/7f320b23bea26d3d17ca20bcebb4456ef6b51dde))
* **internal:** update lock file ([b86e9ec](https://github.com/anthropics/anthropic-sdk-ruby/commit/b86e9ec19cdd6bb82dfcbe193ad5f48f1b585dae))
* **internal:** update spec ([b44172f](https://github.com/anthropics/anthropic-sdk-ruby/commit/b44172f02a80c9a5bcef1beb27e0daa303b25b44))
* **internal:** update spec ([31530cc](https://github.com/anthropics/anthropic-sdk-ruby/commit/31530cc7bc3be027f87f8c2867e37fdb8dfed5a7))
* **internal:** update spec URL ([96a52f8](https://github.com/anthropics/anthropic-sdk-ruby/commit/96a52f8230c608738e9cc4af2e1872440c4569a8))
* **internal:** update spec version ([b37e786](https://github.com/anthropics/anthropic-sdk-ruby/commit/b37e786e38172700a40b316b0e9e6d541d39377d))
* link to param model in method yard docs ([99f6930](https://github.com/anthropics/anthropic-sdk-ruby/commit/99f693069981d3131f8a266f39525adb571a057b))
* make client tests look prettier ([#65](https://github.com/anthropics/anthropic-sdk-ruby/issues/65)) ([7550298](https://github.com/anthropics/anthropic-sdk-ruby/commit/7550298d31b7b7d95835f598ab64f5cc28487890))
* make MFA optional depending on token ([0705343](https://github.com/anthropics/anthropic-sdk-ruby/commit/070534338ab367dc42ed682384ca12431456db08))
* mark non-inheritable SDK internal classes as final ([2f466f1](https://github.com/anthropics/anthropic-sdk-ruby/commit/2f466f1aa87dec750618e130151db0937c1c7433))
* migrate to pattern matching for testing ([e1eb80f](https://github.com/anthropics/anthropic-sdk-ruby/commit/e1eb80f90a0053d60da08d12c268147382aaa3d7))
* minor formatting changes ([8ee908a](https://github.com/anthropics/anthropic-sdk-ruby/commit/8ee908ac1bf58d19a96dfd817a93216b994d9494))
* minor improvements to param type yard doc ([d3ec6af](https://github.com/anthropics/anthropic-sdk-ruby/commit/d3ec6af0fb1d858193c256f34257fb08f09a405f))
* minor refactorings on base client ([4aa03f1](https://github.com/anthropics/anthropic-sdk-ruby/commit/4aa03f1c69e387f5adeb5d63b13c356c2bbeaf89))
* minor scripting improvements ([9fa1667](https://github.com/anthropics/anthropic-sdk-ruby/commit/9fa1667b6fef8f5d9bb454e9fa7c2071dde91cdc))
* misc code formatting changes ([f480392](https://github.com/anthropics/anthropic-sdk-ruby/commit/f4803921ccfb95db91613dc5ee05f34ab01e7b50))
* misc sdk polish ([#52](https://github.com/anthropics/anthropic-sdk-ruby/issues/52)) ([559e927](https://github.com/anthropics/anthropic-sdk-ruby/commit/559e927e9396343681d2c88630ebb533b3c0f70f))
* modify sorbet initializers to better support auto-completion ([06657ca](https://github.com/anthropics/anthropic-sdk-ruby/commit/06657ca0879eb5d9f53803a572a6820cff3bee6b))
* more accurate generic params for stream classes ([00638c2](https://github.com/anthropics/anthropic-sdk-ruby/commit/00638c22862256b1ca328e9a00a7ef67a4ad9762))
* more accurate type annotations for SDK internals ([#27](https://github.com/anthropics/anthropic-sdk-ruby/issues/27)) ([894f4d6](https://github.com/anthropics/anthropic-sdk-ruby/commit/894f4d6f90cd4d5a0e1f710d1af3c0c59bbc044e))
* more aggressive tapioca detection logic for skipping compiler introspection ([#19](https://github.com/anthropics/anthropic-sdk-ruby/issues/19)) ([eeb1f1b](https://github.com/anthropics/anthropic-sdk-ruby/commit/eeb1f1b912be1b8d06f160524685342300dfa9b0))
* more detailed yard docs for base client ([572b2c7](https://github.com/anthropics/anthropic-sdk-ruby/commit/572b2c7b8befe771cb63e6997e59add22b4612a8))
* more detailed yard docs for sdk utils ([75435e2](https://github.com/anthropics/anthropic-sdk-ruby/commit/75435e24a394f0b72b9324c9ac88d9f375860145))
* more explicit privacy annotations ([5dd26ad](https://github.com/anthropics/anthropic-sdk-ruby/commit/5dd26ad3129594ee6955106198793dcba56bca87))
* more readable output when tests fail ([#16](https://github.com/anthropics/anthropic-sdk-ruby/issues/16)) ([83aa368](https://github.com/anthropics/anthropic-sdk-ruby/commit/83aa36887352f46ea611acc3942ebb9655702b22))
* move basemodel examples into tests ([0cf72d1](https://github.com/anthropics/anthropic-sdk-ruby/commit/0cf72d161afd1cd6e6716f1342931adc0d3fa7e1))
* move examples into tests ([9658760](https://github.com/anthropics/anthropic-sdk-ruby/commit/9658760f3370f6920074906adf5845e6801a345c))
* move private classes into internal module ([#42](https://github.com/anthropics/anthropic-sdk-ruby/issues/42)) ([6627f51](https://github.com/anthropics/anthropic-sdk-ruby/commit/6627f51aab8f7289e51c99e43fdbb4b9b614f489))
* order client variables by "importance" ([#38](https://github.com/anthropics/anthropic-sdk-ruby/issues/38)) ([2fc8233](https://github.com/anthropics/anthropic-sdk-ruby/commit/2fc8233bd34737ad45bb7729efbaead33e2660fd))
* re-arrange request-options method definitions ([43da888](https://github.com/anthropics/anthropic-sdk-ruby/commit/43da888b43719fc9477876ea61936d1ac9c8cd62))
* re-order assignment lines to make unions easier to read ([#20](https://github.com/anthropics/anthropic-sdk-ruby/issues/20)) ([fa776d0](https://github.com/anthropics/anthropic-sdk-ruby/commit/fa776d0a85cd23a6a02593d2f71a8c9861609f0e))
* re-order init params in accordance with their optionality ([e6d54b5](https://github.com/anthropics/anthropic-sdk-ruby/commit/e6d54b5d6afba0035f422e5f5313fc90b3908bf5))
* re-order resource classes constructor position ([1dfecdf](https://github.com/anthropics/anthropic-sdk-ruby/commit/1dfecdfd96eb85b449b8abb5281293816754f8be))
* recursively accept `AnyHash` for `BaseModel`s in arrays and hashes ([#11](https://github.com/anthropics/anthropic-sdk-ruby/issues/11)) ([9794ce4](https://github.com/anthropics/anthropic-sdk-ruby/commit/9794ce4cef30beae0c7ae09a19fd3e5fcc0cdf4a))
* reduce test verbosity ([f55e130](https://github.com/anthropics/anthropic-sdk-ruby/commit/f55e1309589874988b5afd6f3bacfe5facdbd030))
* reduce verbosity in type declarations ([#14](https://github.com/anthropics/anthropic-sdk-ruby/issues/14)) ([f92b511](https://github.com/anthropics/anthropic-sdk-ruby/commit/f92b5119be9c95ff26f7b278dc4cacbfa223294f))
* refactor base client internals ([d44a188](https://github.com/anthropics/anthropic-sdk-ruby/commit/d44a188adf96d994c997db9ffa25b005d0e3f34c))
* refactor base client methods ([c220090](https://github.com/anthropics/anthropic-sdk-ruby/commit/c220090382da588ca376642945b067142a7c86e6))
* refactor base client methods ([b0fde06](https://github.com/anthropics/anthropic-sdk-ruby/commit/b0fde06c0c7f287e9c0b6a8dfd1dcbe5538071dd))
* refactor BasePage to have initializer ([0f72312](https://github.com/anthropics/anthropic-sdk-ruby/commit/0f723122b85858f3665b098f4a8ed0547366e4fa))
* refactor util method signatures ([aec6d2b](https://github.com/anthropics/anthropic-sdk-ruby/commit/aec6d2b18c9bff2e7bc72799a5787ee547c01683))
* **refactor:** improve requester internals ([5e026ed](https://github.com/anthropics/anthropic-sdk-ruby/commit/5e026ede2b6fd6430a2068b631dfd0251681d5c5))
* relax sorbet enum parameters to allow `String` in addition to `Symbol` ([#37](https://github.com/anthropics/anthropic-sdk-ruby/issues/37)) ([4084602](https://github.com/anthropics/anthropic-sdk-ruby/commit/4084602f8cd7436ea696fbdb3994a1068159063a))
* relocate internal modules ([#26](https://github.com/anthropics/anthropic-sdk-ruby/issues/26)) ([eeedd82](https://github.com/anthropics/anthropic-sdk-ruby/commit/eeedd82e860a067dc6ce0ddabac5ed20f337cf3d))
* remove stale thread local checks ([2cdb176](https://github.com/anthropics/anthropic-sdk-ruby/commit/2cdb176ba5d685cf92246d80c615dd182bd94d69))
* remove unnecessary & confusing module ([#25](https://github.com/anthropics/anthropic-sdk-ruby/issues/25)) ([1743ccc](https://github.com/anthropics/anthropic-sdk-ruby/commit/1743cccb7f80d75bd3034d32e6f9bb501096c81b))
* rename confusing `Type::BooleanModel` to `Type::Boolean` ([#56](https://github.com/anthropics/anthropic-sdk-ruby/issues/56)) ([2fe7368](https://github.com/anthropics/anthropic-sdk-ruby/commit/2fe7368a11d74f9e141510df8a2c1931a5e6915c))
* rename internal type aliases ([8b319e3](https://github.com/anthropics/anthropic-sdk-ruby/commit/8b319e3b4934812507f2c0a99ff22001e121d589))
* rename internal variable ([25c089f](https://github.com/anthropics/anthropic-sdk-ruby/commit/25c089fe52e898b0c6430c1688701d3c57604528))
* rename misleading variable ([e5e2b07](https://github.com/anthropics/anthropic-sdk-ruby/commit/e5e2b07c58209a985b8de233bc51915cf8596b20))
* reorganize import ordering ([47f8d21](https://github.com/anthropics/anthropic-sdk-ruby/commit/47f8d21eb21042199fb9edce52ba9d3c263699d9))
* reorganize request construction hash to mirror HTTP semantics ([255af2c](https://github.com/anthropics/anthropic-sdk-ruby/commit/255af2c3848579ea85f8bd72d0917c283853906c))
* sdk client internal refactoring ([e19893f](https://github.com/anthropics/anthropic-sdk-ruby/commit/e19893fe66ce157e998639933480a481e0078451))
* sdk internal updates ([5dbeb61](https://github.com/anthropics/anthropic-sdk-ruby/commit/5dbeb6159c03f4a2bbf1c339bb1b68d8cf1d1eb5))
* simplify internal utils ([#51](https://github.com/anthropics/anthropic-sdk-ruby/issues/51)) ([42e6f89](https://github.com/anthropics/anthropic-sdk-ruby/commit/42e6f891ff2a40877ebb8e6711f66eb02081285e))
* slightly more consistent type definition layout ([11e35e7](https://github.com/anthropics/anthropic-sdk-ruby/commit/11e35e752fe555f6e9332a906ddb8922d4ca41c0))
* slightly more robust utils ([77f7f35](https://github.com/anthropics/anthropic-sdk-ruby/commit/77f7f35786f2f0b61e088649cba29bf5140eab39))
* slightly more robust utils ([a456b92](https://github.com/anthropics/anthropic-sdk-ruby/commit/a456b92fda2a3e0abb1d0055decd007d4c78e074))
* sort imports via topological dependency & file path ([647f324](https://github.com/anthropics/anthropic-sdk-ruby/commit/647f3248ba989abfbebd6380741e51ef40225f15))
* styling improvements in doc strings ([2c01db4](https://github.com/anthropics/anthropic-sdk-ruby/commit/2c01db4a8c6f83b44d7564ab716dd9e727520514))
* support (deprecated) ruby 3.0 as well ([31885ce](https://github.com/anthropics/anthropic-sdk-ruby/commit/31885ceb0c8c079ffbe80231ac52c878b05c900b))
* support different EOLs in streaming ([20173b9](https://github.com/anthropics/anthropic-sdk-ruby/commit/20173b93ba996f9f2e81dc78c51836f0470d8607))
* switch over to relative requires for gem locals ([064113e](https://github.com/anthropics/anthropic-sdk-ruby/commit/064113e6bebfd523cb3a51e89c1faa113c804453))
* switch to prettier looking sorbet annotations ([#12](https://github.com/anthropics/anthropic-sdk-ruby/issues/12)) ([3a98172](https://github.com/anthropics/anthropic-sdk-ruby/commit/3a98172528f03b4d0dd66f61c06ed96047413522))
* **tests:** limit array example length ([df006e2](https://github.com/anthropics/anthropic-sdk-ruby/commit/df006e2cba144280b8c402f7d27b3e3314559c67))
* **tests:** support overriding base url with an env var ([6c0135b](https://github.com/anthropics/anthropic-sdk-ruby/commit/6c0135b87c12b3eb83060688e218fe32f7c613dd))
* **tests:** support overriding base url with an env var ([4c88087](https://github.com/anthropics/anthropic-sdk-ruby/commit/4c880871e1e87758b6298e5830513de5cd692a02))
* touch up sdk usage examples ([1bd00b5](https://github.com/anthropics/anthropic-sdk-ruby/commit/1bd00b51e17412c40e4091b5d8624d1e3de4a045))
* touch up yard docs with more spec compliant syntax ([dc157ab](https://github.com/anthropics/anthropic-sdk-ruby/commit/dc157ab4157fd29aea5b229a277b6d90766c3f08))
* **types:** add types for Model#initialize ([5a2123b](https://github.com/anthropics/anthropic-sdk-ruby/commit/5a2123b581711ed40c929534dce645279b55c6b2))
* unknown commit message ([796e654](https://github.com/anthropics/anthropic-sdk-ruby/commit/796e65499903e1ba89e11b813157e7d7f977cf2e))
* unknown commit message ([ed20454](https://github.com/anthropics/anthropic-sdk-ruby/commit/ed204542c7414452d58c6e88e0422351f80cbd2b))
* unknown commit message ([cc7ce7e](https://github.com/anthropics/anthropic-sdk-ruby/commit/cc7ce7ef3f3fca39a8766f8c8b141f73c8118aaa))
* unknown commit message ([c4c8a4b](https://github.com/anthropics/anthropic-sdk-ruby/commit/c4c8a4bcd6e00c98066ab07c6300f84cf5d979df))
* unknown commit message ([82f8fe0](https://github.com/anthropics/anthropic-sdk-ruby/commit/82f8fe0a4b73bfb54b23db179da9353f8daa137f))
* unknown commit message ([465bf0b](https://github.com/anthropics/anthropic-sdk-ruby/commit/465bf0b65bfd05d01b01f3bbaf45070ae80c12cc))
* unknown commit message ([7219236](https://github.com/anthropics/anthropic-sdk-ruby/commit/7219236159271fa797f92c91b3b563ae5eb204b5))
* unknown commit message ([b3668b7](https://github.com/anthropics/anthropic-sdk-ruby/commit/b3668b7fcb3c80c17d21127154d05dc0569e8517))
* unknown commit message ([31885ce](https://github.com/anthropics/anthropic-sdk-ruby/commit/31885ceb0c8c079ffbe80231ac52c878b05c900b))
* unknown commit message ([1514045](https://github.com/anthropics/anthropic-sdk-ruby/commit/15140450700479fb0aa738768cdcb4fbb41fc525))
* unknown commit message ([e7d6f17](https://github.com/anthropics/anthropic-sdk-ruby/commit/e7d6f17c083f0e73f59e24b7dc8d5a7254cab574))
* unknown commit message ([042cdbb](https://github.com/anthropics/anthropic-sdk-ruby/commit/042cdbb6f577e4c59dbefc59e8218b5ce113bdc9))
* unknown commit message ([8077201](https://github.com/anthropics/anthropic-sdk-ruby/commit/80772011e1b01b871bf1f35e21d83155ee917f76))
* unknown commit message ([5474b7c](https://github.com/anthropics/anthropic-sdk-ruby/commit/5474b7cd63526f19f83fa240bc800056d42a4360))
* unknown commit message ([7f320b2](https://github.com/anthropics/anthropic-sdk-ruby/commit/7f320b23bea26d3d17ca20bcebb4456ef6b51dde))
* unknown commit message ([46f31db](https://github.com/anthropics/anthropic-sdk-ruby/commit/46f31db2d528096f6a4e2c95890c6dc1e364ea7c))
* unknown commit message ([2fab4c1](https://github.com/anthropics/anthropic-sdk-ruby/commit/2fab4c1d7768b2057f306fde3399638b23ab6544))
* unknown commit message ([c189028](https://github.com/anthropics/anthropic-sdk-ruby/commit/c1890281149d1afae26917e4be142c87946012c8))
* unknown commit message ([5db7d5c](https://github.com/anthropics/anthropic-sdk-ruby/commit/5db7d5c21a6e7225f4c0fecdd7d624c360947823))
* unknown commit message ([3d137b9](https://github.com/anthropics/anthropic-sdk-ruby/commit/3d137b9241e491fdb2d260080db7364774652c72))
* unknown commit message ([8efbf84](https://github.com/anthropics/anthropic-sdk-ruby/commit/8efbf84e789cd434a3d6e32b4d4e629983b3c28b))
* unknown commit message ([aee0601](https://github.com/anthropics/anthropic-sdk-ruby/commit/aee0601a7410743d0424cf33da6804e7cf0b036d))
* unknown commit message ([b95df92](https://github.com/anthropics/anthropic-sdk-ruby/commit/b95df92d0fb45ae6f85c5d509c5bbc7da9eaffaf))
* unknown commit message ([1e748e8](https://github.com/anthropics/anthropic-sdk-ruby/commit/1e748e8e7804b644daec5b40eb5d98e0b4117b92))
* unknown commit message ([5c33a30](https://github.com/anthropics/anthropic-sdk-ruby/commit/5c33a3048ffb561f7f90a5be66373bd58586cd9e))
* unknown commit message ([aec6d2b](https://github.com/anthropics/anthropic-sdk-ruby/commit/aec6d2b18c9bff2e7bc72799a5787ee547c01683))
* unknown commit message ([9ba259f](https://github.com/anthropics/anthropic-sdk-ruby/commit/9ba259f38d13765edc44f2a502022a96b5100aa2))
* unknown commit message ([90fd7b0](https://github.com/anthropics/anthropic-sdk-ruby/commit/90fd7b001899800ffa717715ddcfaa3e3dcc7fc4))
* unknown commit message ([b68ff43](https://github.com/anthropics/anthropic-sdk-ruby/commit/b68ff43484498d3715daa46da014a24f3a506442))
* unknown commit message ([215c716](https://github.com/anthropics/anthropic-sdk-ruby/commit/215c716c41714aad1649c3e8c074ae8cedda053a))
* unknown commit message ([7fc3326](https://github.com/anthropics/anthropic-sdk-ruby/commit/7fc33265423046e2eb66c2623f84d788cf01068e))
* unknown commit message ([fc89d13](https://github.com/anthropics/anthropic-sdk-ruby/commit/fc89d13a94cd9940482a905c620fb87424fc34dd))
* unknown commit message ([f5c2dc1](https://github.com/anthropics/anthropic-sdk-ruby/commit/f5c2dc1d21dc3e3696c14774a5b177f75c5d2f12))
* unknown commit message ([84aee14](https://github.com/anthropics/anthropic-sdk-ruby/commit/84aee14d4da446e19a937757b3090b6508284a00))
* unknown commit message ([572b2c7](https://github.com/anthropics/anthropic-sdk-ruby/commit/572b2c7b8befe771cb63e6997e59add22b4612a8))
* unknown commit message ([75435e2](https://github.com/anthropics/anthropic-sdk-ruby/commit/75435e24a394f0b72b9324c9ac88d9f375860145))
* unknown commit message ([8ee908a](https://github.com/anthropics/anthropic-sdk-ruby/commit/8ee908ac1bf58d19a96dfd817a93216b994d9494))
* unknown commit message ([8a7bf3e](https://github.com/anthropics/anthropic-sdk-ruby/commit/8a7bf3e18085a4b3345ea2aac3bb210f9e8656c6))
* unknown commit message ([e6d54b5](https://github.com/anthropics/anthropic-sdk-ruby/commit/e6d54b5d6afba0035f422e5f5313fc90b3908bf5))
* unknown commit message ([dc157ab](https://github.com/anthropics/anthropic-sdk-ruby/commit/dc157ab4157fd29aea5b229a277b6d90766c3f08))
* unknown commit message ([1dfecdf](https://github.com/anthropics/anthropic-sdk-ruby/commit/1dfecdfd96eb85b449b8abb5281293816754f8be))
* unknown commit message ([0291b49](https://github.com/anthropics/anthropic-sdk-ruby/commit/0291b49a288d313b85c2c21c157f42c1b42701a5))
* unknown commit message ([dc68ceb](https://github.com/anthropics/anthropic-sdk-ruby/commit/dc68cebaee5b7c4bbc02214559c96b563bfccfa2))
* unknown commit message ([ae072d7](https://github.com/anthropics/anthropic-sdk-ruby/commit/ae072d7ea84e706b7526b3f22fac55eb6e31ac2d))
* unknown commit message ([815f6f1](https://github.com/anthropics/anthropic-sdk-ruby/commit/815f6f11698e10950dc2115b1de288dc3d4a8f65))
* unknown commit message ([51ee769](https://github.com/anthropics/anthropic-sdk-ruby/commit/51ee76983abf2bac28fb139f5c1638909f23e92f))
* unknown commit message ([ee8dc80](https://github.com/anthropics/anthropic-sdk-ruby/commit/ee8dc80005908f785510b33762436e9677300880))
* unknown commit message ([2e32e31](https://github.com/anthropics/anthropic-sdk-ruby/commit/2e32e3181cfd76314185de62589499c8dbdcf8fa))
* unknown commit message ([e49c40b](https://github.com/anthropics/anthropic-sdk-ruby/commit/e49c40ba9a4db9226d179bc9ce419a017e27fe3f))
* unknown commit message ([8e10e1e](https://github.com/anthropics/anthropic-sdk-ruby/commit/8e10e1e53cca77f8467e7fda059c61bba7c21a18))
* unknown commit message ([9fa1667](https://github.com/anthropics/anthropic-sdk-ruby/commit/9fa1667b6fef8f5d9bb454e9fa7c2071dde91cdc))
* unknown commit message ([545f35f](https://github.com/anthropics/anthropic-sdk-ruby/commit/545f35f993bec8f63a7557fd13c78d2aee88c5ac))
* unknown commit message ([b2a17dc](https://github.com/anthropics/anthropic-sdk-ruby/commit/b2a17dc2e586ca85525bb05418664a5e4fc40bd2))
* unknown commit message ([3ac9239](https://github.com/anthropics/anthropic-sdk-ruby/commit/3ac92395e1de0f40d6ca30957a176f153b6d2daf))
* unknown commit message ([4758f2f](https://github.com/anthropics/anthropic-sdk-ruby/commit/4758f2f69bfbf8491b76f491bde6fa4f24a671e7))
* unknown commit message ([203ea8e](https://github.com/anthropics/anthropic-sdk-ruby/commit/203ea8ef2e94df101ed3f451c16e6dc969fe5e77))
* unknown commit message ([7079e3b](https://github.com/anthropics/anthropic-sdk-ruby/commit/7079e3b7ee61fc09f8a6880b3932dd4c6901d5d4))
* unknown commit message ([20323f4](https://github.com/anthropics/anthropic-sdk-ruby/commit/20323f4dcb37aa8686eccd8d4ab2350172c8c8bd))
* unknown commit message ([5626317](https://github.com/anthropics/anthropic-sdk-ruby/commit/56263177532d4bccc8229d051ea05ed1fe682e6c))
* unknown commit message ([1943720](https://github.com/anthropics/anthropic-sdk-ruby/commit/194372003c37f9a22975f4a0c780afbecdee4438))
* unknown commit message ([e1eb80f](https://github.com/anthropics/anthropic-sdk-ruby/commit/e1eb80f90a0053d60da08d12c268147382aaa3d7))
* unknown commit message ([8f1a061](https://github.com/anthropics/anthropic-sdk-ruby/commit/8f1a06136c031fb71d5d17d7943f2cb060513f42))
* unknown commit message ([6707fde](https://github.com/anthropics/anthropic-sdk-ruby/commit/6707fdea9040664f1010794aaf86b2b21bf6f414))
* unknown commit message ([bf74451](https://github.com/anthropics/anthropic-sdk-ruby/commit/bf74451cc475989c3338b2d8198650c78162e8d6))
* unknown commit message ([132f23a](https://github.com/anthropics/anthropic-sdk-ruby/commit/132f23a2c56155d618c20eca7accb4abf85e39a2))
* unknown commit message ([cf3d9cd](https://github.com/anthropics/anthropic-sdk-ruby/commit/cf3d9cd398495f253ce1421861ed5f37c97e36f0))
* unknown commit message ([b44172f](https://github.com/anthropics/anthropic-sdk-ruby/commit/b44172f02a80c9a5bcef1beb27e0daa303b25b44))
* unknown commit message ([83e9ed4](https://github.com/anthropics/anthropic-sdk-ruby/commit/83e9ed4201cdc3f0ead4f522bbcc6e54705d9557))
* unknown commit message ([90e3e26](https://github.com/anthropics/anthropic-sdk-ruby/commit/90e3e26ee15715739f04feb98f92d1cf748a4801))
* unknown commit message ([43da888](https://github.com/anthropics/anthropic-sdk-ruby/commit/43da888b43719fc9477876ea61936d1ac9c8cd62))
* unknown commit message ([5dd26ad](https://github.com/anthropics/anthropic-sdk-ruby/commit/5dd26ad3129594ee6955106198793dcba56bca87))
* unknown commit message ([b6ade22](https://github.com/anthropics/anthropic-sdk-ruby/commit/b6ade22118bffcf1b51f098ffe6410daa02ff83f))
* unknown commit message ([c390289](https://github.com/anthropics/anthropic-sdk-ruby/commit/c390289347c64d51b9f8abcd0dace801b1d63bf2))
* unknown commit message ([a456b92](https://github.com/anthropics/anthropic-sdk-ruby/commit/a456b92fda2a3e0abb1d0055decd007d4c78e074))
* unknown commit message ([99f6930](https://github.com/anthropics/anthropic-sdk-ruby/commit/99f693069981d3131f8a266f39525adb571a057b))
* unknown commit message ([2c01db4](https://github.com/anthropics/anthropic-sdk-ruby/commit/2c01db4a8c6f83b44d7564ab716dd9e727520514))
* unknown commit message ([ec36fe1](https://github.com/anthropics/anthropic-sdk-ruby/commit/ec36fe126bf160d285c0c4f0ccda134ff7e87fc1))
* unknown commit message ([9c6e7e6](https://github.com/anthropics/anthropic-sdk-ruby/commit/9c6e7e615fbba8676ed2d89ac4c5ddb1fae36efd))
* unknown commit message ([25c089f](https://github.com/anthropics/anthropic-sdk-ruby/commit/25c089fe52e898b0c6430c1688701d3c57604528))
* unknown commit message ([b63d653](https://github.com/anthropics/anthropic-sdk-ruby/commit/b63d6536fd5dd18d6383773e1b3453bfe15e0a23))
* unknown commit message ([bacbf53](https://github.com/anthropics/anthropic-sdk-ruby/commit/bacbf534fc9d91cb9ebd52211d8a0dfe2fafbae8))
* unknown commit message ([f55e130](https://github.com/anthropics/anthropic-sdk-ruby/commit/f55e1309589874988b5afd6f3bacfe5facdbd030))
* unknown commit message ([702735e](https://github.com/anthropics/anthropic-sdk-ruby/commit/702735e13fffe8ce79fa2fcd5214c6212f2c4ffb))
* unknown commit message ([236247b](https://github.com/anthropics/anthropic-sdk-ruby/commit/236247b370cfd126baa9399cfbb1b1b02b7a2af0))
* unknown commit message ([992a146](https://github.com/anthropics/anthropic-sdk-ruby/commit/992a146f76e9f3b304aebddd7650348c03eb69ce))
* unknown commit message ([fd5d65f](https://github.com/anthropics/anthropic-sdk-ruby/commit/fd5d65f8ba819b5d60af587b702df616d11befee))
* unknown commit message ([f480392](https://github.com/anthropics/anthropic-sdk-ruby/commit/f4803921ccfb95db91613dc5ee05f34ab01e7b50))
* unknown commit message ([a825225](https://github.com/anthropics/anthropic-sdk-ruby/commit/a825225707d55f91176b903c363b5e76a7f1e906))
* unknown commit message ([1e8f0d7](https://github.com/anthropics/anthropic-sdk-ruby/commit/1e8f0d72e00907060b9df8f5f490754ff2f42218))
* unknown commit message ([f5e32b6](https://github.com/anthropics/anthropic-sdk-ruby/commit/f5e32b6890b4b97d6ef555565d63fd8a233fc0b1))
* unknown commit message ([255af2c](https://github.com/anthropics/anthropic-sdk-ruby/commit/255af2c3848579ea85f8bd72d0917c283853906c))
* unknown commit message ([0f8f0d3](https://github.com/anthropics/anthropic-sdk-ruby/commit/0f8f0d3b22c9f3efed74e3a7fe2fb1adb877ba87))
* unknown commit message ([c815c7f](https://github.com/anthropics/anthropic-sdk-ruby/commit/c815c7f17c6bc7f8019791ce62bc54d221b64664))
* unknown commit message ([67f68dc](https://github.com/anthropics/anthropic-sdk-ruby/commit/67f68dc59e2e0f58061ce2afb4a320c0d65a7eba))
* unknown commit message ([7a4e479](https://github.com/anthropics/anthropic-sdk-ruby/commit/7a4e479d298bcc2243d159a8c23ffc2607944fbc))
* unknown commit message ([df006e2](https://github.com/anthropics/anthropic-sdk-ruby/commit/df006e2cba144280b8c402f7d27b3e3314559c67))
* unknown commit message ([a7f4b77](https://github.com/anthropics/anthropic-sdk-ruby/commit/a7f4b7763091c10ce3fdf243309aa75069e5aedb))
* unknown commit message ([7546811](https://github.com/anthropics/anthropic-sdk-ruby/commit/7546811d6d177d27f2ba09e28cbe44fa959c3eb8))
* unknown commit message ([7699572](https://github.com/anthropics/anthropic-sdk-ruby/commit/769957257171548b0a06d98d3ebfc419aa7a4fd1))
* unknown commit message ([b09f15f](https://github.com/anthropics/anthropic-sdk-ruby/commit/b09f15f86879bc710a8fc37d484dbfd089cb6eb5))
* unknown commit message ([fefdaf2](https://github.com/anthropics/anthropic-sdk-ruby/commit/fefdaf26152537af76bc4fc97fa471bf16948e3d))
* unknown commit message ([d44a188](https://github.com/anthropics/anthropic-sdk-ruby/commit/d44a188adf96d994c997db9ffa25b005d0e3f34c))
* unknown commit message ([c3e2c09](https://github.com/anthropics/anthropic-sdk-ruby/commit/c3e2c09d295b6ce365ec3a0311f86e5e2ba57f47))
* unknown commit message ([780ccfe](https://github.com/anthropics/anthropic-sdk-ruby/commit/780ccfecae00c632bb678726ce9fe5a3b97f3d01))
* unknown commit message ([633147d](https://github.com/anthropics/anthropic-sdk-ruby/commit/633147d2f482e15bc16f61ef77c9fd9249d23b31))
* unknown commit message ([69c38f7](https://github.com/anthropics/anthropic-sdk-ruby/commit/69c38f74e4af30eff3d9bfd77a657b1e8a02f88e))
* unknown commit message ([213172e](https://github.com/anthropics/anthropic-sdk-ruby/commit/213172e4cef378fc280fee3429b6e449b33efdb0))
* unknown commit message ([ff4c067](https://github.com/anthropics/anthropic-sdk-ruby/commit/ff4c0674a5ef8d6658b015e52b4a02edf3e1004b))
* unknown commit message ([b0fde06](https://github.com/anthropics/anthropic-sdk-ruby/commit/b0fde06c0c7f287e9c0b6a8dfd1dcbe5538071dd))
* unknown commit message ([6fae646](https://github.com/anthropics/anthropic-sdk-ruby/commit/6fae6460a3e83a0683e3182cc90085eb39681a26))
* unknown commit message ([979744f](https://github.com/anthropics/anthropic-sdk-ruby/commit/979744f4b520a341ea1508e44e5b33f9362d1029))
* unknown commit message ([4aa03f1](https://github.com/anthropics/anthropic-sdk-ruby/commit/4aa03f1c69e387f5adeb5d63b13c356c2bbeaf89))
* unknown commit message ([4e4523e](https://github.com/anthropics/anthropic-sdk-ruby/commit/4e4523ec5cbdb95704580a2d8b3d9b6b92164656))
* unknown commit message ([63e1284](https://github.com/anthropics/anthropic-sdk-ruby/commit/63e1284ece645a08e2d692440204d1ea118f2244))
* unknown commit message ([e3f3559](https://github.com/anthropics/anthropic-sdk-ruby/commit/e3f355964dafb934fbef49bf94bc0b7cd5e64423))
* unknown commit message ([b37e786](https://github.com/anthropics/anthropic-sdk-ruby/commit/b37e786e38172700a40b316b0e9e6d541d39377d))
* unknown commit message ([d3ec6af](https://github.com/anthropics/anthropic-sdk-ruby/commit/d3ec6af0fb1d858193c256f34257fb08f09a405f))
* unknown commit message ([1acdd2b](https://github.com/anthropics/anthropic-sdk-ruby/commit/1acdd2b1d6e3b51c169f17ce102d3f1718c93822))
* unknown commit message ([064113e](https://github.com/anthropics/anthropic-sdk-ruby/commit/064113e6bebfd523cb3a51e89c1faa113c804453))
* unknown commit message ([742f2a7](https://github.com/anthropics/anthropic-sdk-ruby/commit/742f2a78ee1b82457af4c7582033d87d9f38283f))
* unknown commit message ([31530cc](https://github.com/anthropics/anthropic-sdk-ruby/commit/31530cc7bc3be027f87f8c2867e37fdb8dfed5a7))
* unknown commit message ([b82e233](https://github.com/anthropics/anthropic-sdk-ruby/commit/b82e2336c27fa8ee9984a83e51ed6a3da765ac31))
* unknown commit message ([20b9526](https://github.com/anthropics/anthropic-sdk-ruby/commit/20b9526bb8503d9692753950650fefb455df8a92))
* unknown commit message ([7f4152d](https://github.com/anthropics/anthropic-sdk-ruby/commit/7f4152d13445a044bd4bb1c2301adc6be16cd61f))
* unknown commit message ([30e430a](https://github.com/anthropics/anthropic-sdk-ruby/commit/30e430a1891c263932a353cac9f4385a1f21e773))
* unknown commit message ([e1845c3](https://github.com/anthropics/anthropic-sdk-ruby/commit/e1845c338d966ab5cd9254b9ab1988875a3d96bb))
* unknown commit message ([037d377](https://github.com/anthropics/anthropic-sdk-ruby/commit/037d377178c216c7284b7a808a5bf6a683040450))
* unknown commit message ([5a2123b](https://github.com/anthropics/anthropic-sdk-ruby/commit/5a2123b581711ed40c929534dce645279b55c6b2))
* unknown commit message ([217f24b](https://github.com/anthropics/anthropic-sdk-ruby/commit/217f24bd034281d52a45b7fa8391a4207f2eec96))
* unknown commit message ([96a52f8](https://github.com/anthropics/anthropic-sdk-ruby/commit/96a52f8230c608738e9cc4af2e1872440c4569a8))
* unknown commit message ([4c88087](https://github.com/anthropics/anthropic-sdk-ruby/commit/4c880871e1e87758b6298e5830513de5cd692a02))
* unknown commit message ([3907f0b](https://github.com/anthropics/anthropic-sdk-ruby/commit/3907f0b22be2fc9eac8f61482046f0d8800cf624))
* unknown commit message ([f8bef83](https://github.com/anthropics/anthropic-sdk-ruby/commit/f8bef83e309e6f54d29e4f00268dc344241f8032))
* update basic usage examples ([d573682](https://github.com/anthropics/anthropic-sdk-ruby/commit/d573682cf78c7347059fa306e2b3cbee7dedfdf9))
* update custom timeout header name ([c4c9870](https://github.com/anthropics/anthropic-sdk-ruby/commit/c4c987007a36a34c100e48383efdd29d33bc43ca))
* update deps ([4736fe3](https://github.com/anthropics/anthropic-sdk-ruby/commit/4736fe3b24fafff748257cd21db8c265dfe4f707))
* update deps ([73f1827](https://github.com/anthropics/anthropic-sdk-ruby/commit/73f1827fa9b4cde920df59249a0c8fc27d978b06))
* update lockfile ([92c697d](https://github.com/anthropics/anthropic-sdk-ruby/commit/92c697d2db8f48f45ddae69e1c7fca7c713b2662))
* update readme ([#28](https://github.com/anthropics/anthropic-sdk-ruby/issues/28)) ([6f56971](https://github.com/anthropics/anthropic-sdk-ruby/commit/6f56971455470f4bfd59b5035a765cab35a6c1d8))
* update sorbet annotations for vertex and bedrock clients ([5310e3b](https://github.com/anthropics/anthropic-sdk-ruby/commit/5310e3b18c7c2f804e947419eb2abcec79633bec))
* update sorbet examples ([0a55362](https://github.com/anthropics/anthropic-sdk-ruby/commit/0a55362427a4d1f2f0bcf590d50d2a3356be8f64))
* update yard comment formatting ([#62](https://github.com/anthropics/anthropic-sdk-ruby/issues/62)) ([f3f4c25](https://github.com/anthropics/anthropic-sdk-ruby/commit/f3f4c25b8fe2bfe39d0362541ac76a912cdf3b49))
* updated lockfile ([187ea67](https://github.com/anthropics/anthropic-sdk-ruby/commit/187ea67c171d3ada873fc316ed6fcaf1443e694e))
* use `has_more` for pagination ([4e238c5](https://github.com/anthropics/anthropic-sdk-ruby/commit/4e238c5ad7f77069dcd16265c801bddcec5fd935))
* use concise syntax for pattern matching ([c1947ac](https://github.com/anthropics/anthropic-sdk-ruby/commit/c1947ac4cbc343a6e81f7eba678314e33385127a))
* use fully qualified name in sorbet README example ([#31](https://github.com/anthropics/anthropic-sdk-ruby/issues/31)) ([47a4d11](https://github.com/anthropics/anthropic-sdk-ruby/commit/47a4d11c13630c10f742998ea11d28f68c54ffc1))
* use generics instead of overloading for sorbet type definitions ([6ea42de](https://github.com/anthropics/anthropic-sdk-ruby/commit/6ea42dee14dc4b9086bcc1a79dcd2987da790c74))
* use more descriptive rubocop output format ([f5c2dc1](https://github.com/anthropics/anthropic-sdk-ruby/commit/f5c2dc1d21dc3e3696c14774a5b177f75c5d2f12))
* yard doc improvements ([e3f3559](https://github.com/anthropics/anthropic-sdk-ruby/commit/e3f355964dafb934fbef49bf94bc0b7cd5e64423))


### Documentation

* update URLs from stainlessapi.com to stainless.com ([2ac10de](https://github.com/anthropics/anthropic-sdk-ruby/commit/2ac10decee796a6b8222da70023e235a74877a7a))
* use latest sonnet in example snippets ([236247b](https://github.com/anthropics/anthropic-sdk-ruby/commit/236247b370cfd126baa9399cfbb1b1b02b7a2af0))


### Refactors

* avoid unnecessary setter invocation ([c815c7f](https://github.com/anthropics/anthropic-sdk-ruby/commit/c815c7f17c6bc7f8019791ce62bc54d221b64664))
* clean up base client send_request method ([213172e](https://github.com/anthropics/anthropic-sdk-ruby/commit/213172e4cef378fc280fee3429b6e449b33efdb0))
* client constructor ([7699572](https://github.com/anthropics/anthropic-sdk-ruby/commit/769957257171548b0a06d98d3ebfc419aa7a4fd1))
* **client:** extract ContentBlockParam type ([7546811](https://github.com/anthropics/anthropic-sdk-ruby/commit/7546811d6d177d27f2ba09e28cbe44fa959c3eb8))
* **client:** impose consistent sdk internals layout ([1e748e8](https://github.com/anthropics/anthropic-sdk-ruby/commit/1e748e8e7804b644daec5b40eb5d98e0b4117b92))
* extract out url handling functions into utils ([4e4523e](https://github.com/anthropics/anthropic-sdk-ruby/commit/4e4523ec5cbdb95704580a2d8b3d9b6b92164656))
* extract some base client internals into utils ([3a2d596](https://github.com/anthropics/anthropic-sdk-ruby/commit/3a2d596e223eb8e9ea8244468963076e15e79db4))
* private base client internals ([fefdaf2](https://github.com/anthropics/anthropic-sdk-ruby/commit/fefdaf26152537af76bc4fc97fa471bf16948e3d))
* remove special testing only request header ([bacbf53](https://github.com/anthropics/anthropic-sdk-ruby/commit/bacbf534fc9d91cb9ebd52211d8a0dfe2fafbae8))
