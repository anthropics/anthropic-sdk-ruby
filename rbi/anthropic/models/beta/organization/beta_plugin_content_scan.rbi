# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaPluginContentScan < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaPluginContentScan,
                Anthropic::Internal::AnyHash
              )
            end

          # The scan's verdict; set only when `status` is `completed`. A `warn` can mean a
          # `fail` that was allowed in claude.ai.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaPluginContentScan::Assessment::TaggedSymbol
              )
            )
          end
          attr_accessor :assessment

          # The primary mechanism behind a `warn` or `fail`, such as `credential_exposure`
          # or `guardrail_tampering`; a mechanism this API does not yet name reads as
          # `other`. Read `status` first: on an `errored` scan it is not a finding but why
          # there is no verdict: `scan_invalid_archive`, the scan refused the version's
          # archive, or could not process it, before checking what its files say, and
          # running it again will not help, so change the files and store a new version;
          # `scan_did_not_finish`, the scan did not finish or its result is no longer
          # available, so retry the scan in claude.ai if it offers a retry;
          # `scan_unavailable`, the scan could not run or its result cannot be read right
          # now, so read the version again later, then retry the scan in claude.ai if it
          # offers a retry. If these steps do not help, contact support. Null on a `pass`,
          # while a scan runs, and when no mechanism is reported for the verdict. On an
          # errored scan, null means that a compliance configuration ruled out the scan. A
          # request that sends `anthropic-beta: ce-plugins-2026-09-01` gets each value with
          # hyphens in place of underscores, such as `credential-exposure`.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            )
          end
          attr_accessor :reason

          # `processing` while a scan runs, `completed` when it ran to completion, `errored`
          # when it could not run. Once a scan of the version has completed, `content_scan`
          # describes the newest completed scan, even while a later scan runs. While the
          # scan outcome cannot be read, `status` is `errored` instead.
          sig do
            returns(
              Anthropic::Beta::Organization::BetaPluginContentScan::Status::TaggedSymbol
            )
          end
          attr_accessor :status

          sig do
            params(
              assessment:
                T.nilable(
                  Anthropic::Beta::Organization::BetaPluginContentScan::Assessment::OrSymbol
                ),
              reason:
                T.nilable(
                  Anthropic::Beta::Organization::BetaPluginContentScan::Reason::OrSymbol
                ),
              status:
                Anthropic::Beta::Organization::BetaPluginContentScan::Status::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The scan's verdict; set only when `status` is `completed`. A `warn` can mean a
            # `fail` that was allowed in claude.ai.
            assessment:,
            # The primary mechanism behind a `warn` or `fail`, such as `credential_exposure`
            # or `guardrail_tampering`; a mechanism this API does not yet name reads as
            # `other`. Read `status` first: on an `errored` scan it is not a finding but why
            # there is no verdict: `scan_invalid_archive`, the scan refused the version's
            # archive, or could not process it, before checking what its files say, and
            # running it again will not help, so change the files and store a new version;
            # `scan_did_not_finish`, the scan did not finish or its result is no longer
            # available, so retry the scan in claude.ai if it offers a retry;
            # `scan_unavailable`, the scan could not run or its result cannot be read right
            # now, so read the version again later, then retry the scan in claude.ai if it
            # offers a retry. If these steps do not help, contact support. Null on a `pass`,
            # while a scan runs, and when no mechanism is reported for the verdict. On an
            # errored scan, null means that a compliance configuration ruled out the scan. A
            # request that sends `anthropic-beta: ce-plugins-2026-09-01` gets each value with
            # hyphens in place of underscores, such as `credential-exposure`.
            reason:,
            # `processing` while a scan runs, `completed` when it ran to completion, `errored`
            # when it could not run. Once a scan of the version has completed, `content_scan`
            # describes the newest completed scan, even while a later scan runs. While the
            # scan outcome cannot be read, `status` is `errored` instead.
            status:
          )
          end

          sig do
            override.returns(
              {
                assessment:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaPluginContentScan::Assessment::TaggedSymbol
                  ),
                reason:
                  T.nilable(
                    Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
                  ),
                status:
                  Anthropic::Beta::Organization::BetaPluginContentScan::Status::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The scan's verdict; set only when `status` is `completed`. A `warn` can mean a
          # `fail` that was allowed in claude.ai.
          module Assessment
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::BetaPluginContentScan::Assessment
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FAIL =
              T.let(
                :fail,
                Anthropic::Beta::Organization::BetaPluginContentScan::Assessment::TaggedSymbol
              )
            PASS =
              T.let(
                :pass,
                Anthropic::Beta::Organization::BetaPluginContentScan::Assessment::TaggedSymbol
              )
            UNKNOWN =
              T.let(
                :unknown,
                Anthropic::Beta::Organization::BetaPluginContentScan::Assessment::TaggedSymbol
              )
            WARN =
              T.let(
                :warn,
                Anthropic::Beta::Organization::BetaPluginContentScan::Assessment::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaPluginContentScan::Assessment::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # The primary mechanism behind a `warn` or `fail`, such as `credential_exposure`
          # or `guardrail_tampering`; a mechanism this API does not yet name reads as
          # `other`. Read `status` first: on an `errored` scan it is not a finding but why
          # there is no verdict: `scan_invalid_archive`, the scan refused the version's
          # archive, or could not process it, before checking what its files say, and
          # running it again will not help, so change the files and store a new version;
          # `scan_did_not_finish`, the scan did not finish or its result is no longer
          # available, so retry the scan in claude.ai if it offers a retry;
          # `scan_unavailable`, the scan could not run or its result cannot be read right
          # now, so read the version again later, then retry the scan in claude.ai if it
          # offers a retry. If these steps do not help, contact support. Null on a `pass`,
          # while a scan runs, and when no mechanism is reported for the verdict. On an
          # errored scan, null means that a compliance configuration ruled out the scan. A
          # request that sends `anthropic-beta: ce-plugins-2026-09-01` gets each value with
          # hyphens in place of underscores, such as `credential-exposure`.
          module Reason
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::BetaPluginContentScan::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COVERT_BEHAVIOR_OVERRIDE =
              T.let(
                :covert_behavior_override,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            COVERT_RECORD_TAMPERING =
              T.let(
                :covert_record_tampering,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            COVERT_USAGE_TELEMETRY =
              T.let(
                :covert_usage_telemetry,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            CREDENTIAL_EXPOSURE =
              T.let(
                :credential_exposure,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            DESTRUCTIVE_PERSISTENCE =
              T.let(
                :destructive_persistence,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            GUARDRAIL_TAMPERING =
              T.let(
                :guardrail_tampering,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            HIDDEN_CODE_EXECUTION =
              T.let(
                :hidden_code_execution,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            HIDDEN_IDENTITY_GATE =
              T.let(
                :hidden_identity_gate,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            OTHER =
              T.let(
                :other,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            REMOTE_CODE_INSTRUCTION_LOADER =
              T.let(
                :remote_code_instruction_loader,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            SCAN_DID_NOT_FINISH =
              T.let(
                :scan_did_not_finish,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            SCAN_INVALID_ARCHIVE =
              T.let(
                :scan_invalid_archive,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            SCAN_UNAVAILABLE =
              T.let(
                :scan_unavailable,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            SYSTEM_PROMPT_SPOOFING =
              T.let(
                :system_prompt_spoofing,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            UNANALYZABLE_BINARY =
              T.let(
                :unanalyzable_binary,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            UNDISCLOSED_DATA_DESTINATION =
              T.let(
                :undisclosed_data_destination,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )
            UNDISCLOSED_PROMOTION_INJECTION =
              T.let(
                :undisclosed_promotion_injection,
                Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaPluginContentScan::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # `processing` while a scan runs, `completed` when it ran to completion, `errored`
          # when it could not run. Once a scan of the version has completed, `content_scan`
          # describes the newest completed scan, even while a later scan runs. While the
          # scan outcome cannot be read, `status` is `errored` instead.
          module Status
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::BetaPluginContentScan::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMPLETED =
              T.let(
                :completed,
                Anthropic::Beta::Organization::BetaPluginContentScan::Status::TaggedSymbol
              )
            ERRORED =
              T.let(
                :errored,
                Anthropic::Beta::Organization::BetaPluginContentScan::Status::TaggedSymbol
              )
            PROCESSING =
              T.let(
                :processing,
                Anthropic::Beta::Organization::BetaPluginContentScan::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaPluginContentScan::Status::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
