# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockSessionListItem < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the session.
          sig { returns(String) }
          attr_accessor :id

          # The ID and the version of the agent that the session was created from. Retrieve
          # the session to read its copy of the agent.
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemAgent
            )
          end
          attr_reader :agent

          sig do
            params(
              agent:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemAgent::OrHash
            ).void
          end
          attr_writer :agent

          # When the session was archived. Null if not archived.
          sig { returns(T.nilable(Time)) }
          attr_accessor :archived_at

          # When the session was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # True when the caller that made this list request created the session. Otherwise
          # false.
          sig { returns(T::Boolean) }
          attr_accessor :created_by_me

          # ARN of the session itself, not of an IAM role. It never changes. Null for a
          # session that was created without one.
          sig { returns(T.nilable(String)) }
          attr_accessor :resource_arn

          # The session's memory store resources, each as its type tag and two IDs. A list
          # shows no other kind of resource: a session whose resources are all of other
          # kinds has an empty list here. Retrieve the session to read every resource in
          # full.
          sig do
            returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemMemoryStoreResource
              ]
            )
          end
          attr_accessor :resources

          # Current status of the session.
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status::TaggedSymbol
            )
          end
          attr_accessor :status

          # Human-readable session title. Null until set.
          sig { returns(T.nilable(String)) }
          attr_accessor :title

          sig { returns(Symbol) }
          attr_accessor :type

          # When the session was last updated.
          sig { returns(Time) }
          attr_accessor :updated_at

          # Cumulative token usage for the session. A list returns only `input_tokens` and
          # `output_tokens`.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemUsage
              )
            )
          end
          attr_reader :usage

          sig do
            params(
              usage:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemUsage::OrHash
                )
            ).void
          end
          attr_writer :usage

          # A Managed Agents `session` on Amazon Bedrock, as the list of sessions returns
          # it. This type has only these fields. Of a session's resources, a list shows only
          # the memory stores, each as its type tag and two IDs. To read the other fields,
          # such as `metadata`, `stats`, the full `agent` and every resource in full,
          # retrieve the session by its `id`.
          sig do
            params(
              id: String,
              agent:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemAgent::OrHash,
              archived_at: T.nilable(Time),
              created_at: Time,
              created_by_me: T::Boolean,
              resource_arn: T.nilable(String),
              resources:
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemMemoryStoreResource::OrHash
                ],
              status:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status::OrSymbol,
              title: T.nilable(String),
              updated_at: Time,
              usage:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemUsage::OrHash
                ),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier of the session.
            id:,
            # The ID and the version of the agent that the session was created from. Retrieve
            # the session to read its copy of the agent.
            agent:,
            # When the session was archived. Null if not archived.
            archived_at:,
            # When the session was created.
            created_at:,
            # True when the caller that made this list request created the session. Otherwise
            # false.
            created_by_me:,
            # ARN of the session itself, not of an IAM role. It never changes. Null for a
            # session that was created without one.
            resource_arn:,
            # The session's memory store resources, each as its type tag and two IDs. A list
            # shows no other kind of resource: a session whose resources are all of other
            # kinds has an empty list here. Retrieve the session to read every resource in
            # full.
            resources:,
            # Current status of the session.
            status:,
            # Human-readable session title. Null until set.
            title:,
            # When the session was last updated.
            updated_at:,
            # Cumulative token usage for the session. A list returns only `input_tokens` and
            # `output_tokens`.
            usage:,
            type: :session
          )
          end

          sig do
            override.returns(
              {
                id: String,
                agent:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemAgent,
                archived_at: T.nilable(Time),
                created_at: Time,
                created_by_me: T::Boolean,
                resource_arn: T.nilable(String),
                resources:
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemMemoryStoreResource
                  ],
                status:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status::TaggedSymbol,
                title: T.nilable(String),
                type: Symbol,
                updated_at: Time,
                usage:
                  T.nilable(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItemUsage
                  )
              }
            )
          end
          def to_hash
          end

          # Current status of the session.
          module Status
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Transient error occurred, retrying automatically.
            RESCHEDULING =
              T.let(
                :rescheduling,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status::TaggedSymbol
              )

            # Agent is actively executing.
            RUNNING =
              T.let(
                :running,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status::TaggedSymbol
              )

            # Agent is waiting for input, including user messages or tool confirmations. Sessions start in idle.
            IDLE =
              T.let(
                :idle,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status::TaggedSymbol
              )

            # Session has ended, either due to an error or completion.
            TERMINATED =
              T.let(
                :terminated,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionListItem::Status::TaggedSymbol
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
