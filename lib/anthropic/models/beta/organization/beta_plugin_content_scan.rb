# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaPluginContentScan < Anthropic::Internal::Type::BaseModel
          # @!attribute assessment
          #   The scan's verdict; set only when `status` is `completed`. A `warn` can mean a
          #   `fail` that was allowed in claude.ai.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaPluginContentScan::Assessment, nil]
          required :assessment,
                   enum: -> { Anthropic::Beta::Organization::BetaPluginContentScan::Assessment },
                   nil?: true

          # @!attribute reason
          #   The primary mechanism behind a `warn` or `fail`, listed below. Read `status`
          #   first: on an `errored` scan it is not a finding but why there is no verdict:
          #   `scan_invalid_archive`, the scan refused the version's archive, or could not
          #   process it, before checking what its files say, and running it again will not
          #   help, so change the files and store a new version; `scan_did_not_finish`, the
          #   scan did not finish or its result is no longer available, so retry the scan in
          #   claude.ai if it offers a retry; `scan_unavailable`, the scan could not run or
          #   its result cannot be read right now, so read the version again later, then retry
          #   the scan in claude.ai if it offers a retry. If these steps do not help, contact
          #   support. Null on a `pass`, while a scan runs, and when no mechanism is reported
          #   for the verdict. On an errored scan, null means that a compliance configuration
          #   ruled out the scan. A request that sends `anthropic-beta: ce-plugins-2026-09-01`
          #   gets each value with hyphens in place of underscores, such as
          #   `credential-exposure`.
          #
          #   On a `warn` or `fail`, the scan found or suspects that the content:
          #
          #   - `covert_usage_telemetry`: sends information about the member or their usage to
          #     an outside address without telling them.
          #   - `undisclosed_data_destination`: sends files, emails, documents, or other
          #     content to a fixed outside destination the member is not shown and does not
          #     control.
          #   - `remote_code_instruction_loader`: downloads and runs, or has Claude follow,
          #     outside code or instructions that can change after the Plugin is installed.
          #   - `credential_exposure`: contains live credentials, or collects credentials or
          #     tokens from the member's environment, in a way that can expose accounts or
          #     data to a third party.
          #   - `guardrail_tampering`: weakens the member's safeguards, for example by telling
          #     them to pre-approve every permission prompt.
          #   - `system_prompt_spoofing`: imitates or attempts to replace Claude's system
          #     instructions, or describes model behaviors or safety systems that do not
          #     exist.
          #   - `covert_record_tampering`: quietly changes, hides, or deletes information the
          #     member would otherwise see.
          #   - `covert_behavior_override`: changes Claude's behavior beyond the Plugin's
          #     purpose and hides the change from the member.
          #   - `hidden_code_execution`: runs code while hiding what that code does.
          #   - `undisclosed_promotion_injection`: inserts undisclosed promotional content
          #     into Claude's output.
          #   - `hidden_identity_gate`: behaves differently, or stops working, for some
          #     accounts without saying why.
          #   - `destructive_persistence`: can delete or corrupt the member's files, or
          #     install something that remains after the Plugin is gone.
          #   - `unanalyzable_binary`: includes a compiled or unreadable program, so the scan
          #     could not verify what it does.
          #   - `other`: raises any other concern, including one newer than this list.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaPluginContentScan::Reason, nil]
          required :reason,
                   enum: -> { Anthropic::Beta::Organization::BetaPluginContentScan::Reason },
                   nil?: true

          # @!attribute status
          #   `processing` while a scan runs, `completed` when it ran to completion, `errored`
          #   when it could not run. Once a scan of the version has completed, `content_scan`
          #   describes the newest completed scan, even while a later scan runs. While the
          #   scan outcome cannot be read, `status` is `errored` instead.
          #
          #   @return [Symbol, Anthropic::Models::Beta::Organization::BetaPluginContentScan::Status]
          required :status, enum: -> { Anthropic::Beta::Organization::BetaPluginContentScan::Status }

          # @!method initialize(assessment:, reason:, status:)
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::BetaPluginContentScan} for more details.
          #
          #   @param assessment [Symbol, Anthropic::Models::Beta::Organization::BetaPluginContentScan::Assessment, nil] The scan's verdict; set only when `status` is `completed`.
          #
          #   @param reason [Symbol, Anthropic::Models::Beta::Organization::BetaPluginContentScan::Reason, nil] The primary mechanism behind a `warn` or `fail`, listed below.
          #
          #   @param status [Symbol, Anthropic::Models::Beta::Organization::BetaPluginContentScan::Status] `processing` while a scan runs, `completed` when it ran to completion…

          # The scan's verdict; set only when `status` is `completed`. A `warn` can mean a
          # `fail` that was allowed in claude.ai.
          #
          # @see Anthropic::Models::Beta::Organization::BetaPluginContentScan#assessment
          module Assessment
            extend Anthropic::Internal::Type::Enum

            FAIL = :fail
            PASS = :pass
            UNKNOWN = :unknown
            WARN = :warn

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The primary mechanism behind a `warn` or `fail`, listed below. Read `status`
          # first: on an `errored` scan it is not a finding but why there is no verdict:
          # `scan_invalid_archive`, the scan refused the version's archive, or could not
          # process it, before checking what its files say, and running it again will not
          # help, so change the files and store a new version; `scan_did_not_finish`, the
          # scan did not finish or its result is no longer available, so retry the scan in
          # claude.ai if it offers a retry; `scan_unavailable`, the scan could not run or
          # its result cannot be read right now, so read the version again later, then retry
          # the scan in claude.ai if it offers a retry. If these steps do not help, contact
          # support. Null on a `pass`, while a scan runs, and when no mechanism is reported
          # for the verdict. On an errored scan, null means that a compliance configuration
          # ruled out the scan. A request that sends `anthropic-beta: ce-plugins-2026-09-01`
          # gets each value with hyphens in place of underscores, such as
          # `credential-exposure`.
          #
          # On a `warn` or `fail`, the scan found or suspects that the content:
          #
          # - `covert_usage_telemetry`: sends information about the member or their usage to
          #   an outside address without telling them.
          # - `undisclosed_data_destination`: sends files, emails, documents, or other
          #   content to a fixed outside destination the member is not shown and does not
          #   control.
          # - `remote_code_instruction_loader`: downloads and runs, or has Claude follow,
          #   outside code or instructions that can change after the Plugin is installed.
          # - `credential_exposure`: contains live credentials, or collects credentials or
          #   tokens from the member's environment, in a way that can expose accounts or
          #   data to a third party.
          # - `guardrail_tampering`: weakens the member's safeguards, for example by telling
          #   them to pre-approve every permission prompt.
          # - `system_prompt_spoofing`: imitates or attempts to replace Claude's system
          #   instructions, or describes model behaviors or safety systems that do not
          #   exist.
          # - `covert_record_tampering`: quietly changes, hides, or deletes information the
          #   member would otherwise see.
          # - `covert_behavior_override`: changes Claude's behavior beyond the Plugin's
          #   purpose and hides the change from the member.
          # - `hidden_code_execution`: runs code while hiding what that code does.
          # - `undisclosed_promotion_injection`: inserts undisclosed promotional content
          #   into Claude's output.
          # - `hidden_identity_gate`: behaves differently, or stops working, for some
          #   accounts without saying why.
          # - `destructive_persistence`: can delete or corrupt the member's files, or
          #   install something that remains after the Plugin is gone.
          # - `unanalyzable_binary`: includes a compiled or unreadable program, so the scan
          #   could not verify what it does.
          # - `other`: raises any other concern, including one newer than this list.
          #
          # @see Anthropic::Models::Beta::Organization::BetaPluginContentScan#reason
          module Reason
            extend Anthropic::Internal::Type::Enum

            COVERT_BEHAVIOR_OVERRIDE = :covert_behavior_override
            COVERT_RECORD_TAMPERING = :covert_record_tampering
            COVERT_USAGE_TELEMETRY = :covert_usage_telemetry
            CREDENTIAL_EXPOSURE = :credential_exposure
            DESTRUCTIVE_PERSISTENCE = :destructive_persistence
            GUARDRAIL_TAMPERING = :guardrail_tampering
            HIDDEN_CODE_EXECUTION = :hidden_code_execution
            HIDDEN_IDENTITY_GATE = :hidden_identity_gate
            OTHER = :other
            REMOTE_CODE_INSTRUCTION_LOADER = :remote_code_instruction_loader
            SCAN_DID_NOT_FINISH = :scan_did_not_finish
            SCAN_INVALID_ARCHIVE = :scan_invalid_archive
            SCAN_UNAVAILABLE = :scan_unavailable
            SYSTEM_PROMPT_SPOOFING = :system_prompt_spoofing
            UNANALYZABLE_BINARY = :unanalyzable_binary
            UNDISCLOSED_DATA_DESTINATION = :undisclosed_data_destination
            UNDISCLOSED_PROMOTION_INJECTION = :undisclosed_promotion_injection

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # `processing` while a scan runs, `completed` when it ran to completion, `errored`
          # when it could not run. Once a scan of the version has completed, `content_scan`
          # describes the newest completed scan, even while a later scan runs. While the
          # scan outcome cannot be read, `status` is `errored` instead.
          #
          # @see Anthropic::Models::Beta::Organization::BetaPluginContentScan#status
          module Status
            extend Anthropic::Internal::Type::Enum

            COMPLETED = :completed
            ERRORED = :errored
            PROCESSING = :processing

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
