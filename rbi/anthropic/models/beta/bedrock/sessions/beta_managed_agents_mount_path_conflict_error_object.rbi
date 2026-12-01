# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsMountPathConflictErrorObject < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject,
                  Anthropic::Internal::AnyHash
                )
              end

            # Human-readable error description.
            sig { returns(String) }
            attr_accessor :message

            # The `mount_path` of the entry that failed. Null when it could not be identified.
            sig { returns(T.nilable(String)) }
            attr_accessor :path

            # What the client should do next. Always `exhausted`. Create a new session with
            # another path, or change the sandbox. This error can end a running turn with the
            # stop reason `retries_exhausted`. If the session is already idle, it keeps its
            # stop reason, and no `session.status_idle` event follows.
            sig do
              returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject::RetryStatus::Variants
              )
            end
            attr_accessor :retry_status

            sig { returns(Symbol) }
            attr_accessor :type

            # The `mount_path` of an `s3_mount` or `s3_object` is at, above, or under a mount
            # the sandbox already holds. An `s3_object` under storage kept for this session
            # alone, such as AgentCore session storage, is not a conflict. A retry cannot
            # clear the conflict: create a new session with another path, or change the
            # sandbox.
            sig do
              params(
                message: String,
                path: T.nilable(String),
                retry_status:
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal::OrHash
                  ),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Human-readable error description.
              message:,
              # The `mount_path` of the entry that failed. Null when it could not be identified.
              path:,
              # What the client should do next. Always `exhausted`. Create a new session with
              # another path, or change the sandbox. This error can end a running turn with the
              # stop reason `retries_exhausted`. If the session is already idle, it keeps its
              # stop reason, and no `session.status_idle` event follows.
              retry_status:,
              type: :mount_path_conflict_error
            )
            end

            sig do
              override.returns(
                {
                  message: String,
                  path: T.nilable(String),
                  retry_status:
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject::RetryStatus::Variants,
                  type: Symbol
                }
              )
            end
            def to_hash
            end

            # What the client should do next. Always `exhausted`. Create a new session with
            # another path, or change the sandbox. This error can end a running turn with the
            # stop reason `retries_exhausted`. If the session is already idle, it keeps its
            # stop reason, and no `session.status_idle` event follows.
            module RetryStatus
              extend Anthropic::Internal::Type::Union

              Variants =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying,
                    Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted,
                    Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal
                  )
                end

              module Type
                extend Anthropic::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject::RetryStatus::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                RETRYING =
                  T.let(
                    :retrying,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject::RetryStatus::Type::TaggedSymbol
                  )
                EXHAUSTED =
                  T.let(
                    :exhausted,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject::RetryStatus::Type::TaggedSymbol
                  )
                TERMINAL =
                  T.let(
                    :terminal,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject::RetryStatus::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject::RetryStatus::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject::RetryStatus::Variants
                  ]
                )
              end
              def self.variants
              end

              # Creates a new instance of the variant class whose `type` matches the given
              # value, passing the remaining arguments to its constructor.
              sig do
                params(
                  type:
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject::RetryStatus::Type::OrSymbol
                ).returns(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsMountPathConflictErrorObject::RetryStatus::Variants
                )
              end
              def self.new(type:)
              end
            end
          end
        end
      end
    end
  end
end
