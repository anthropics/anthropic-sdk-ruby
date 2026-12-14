# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserDefineOutcomeEvent < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent,
                  Anthropic::Internal::AnyHash
                )
              end

            # Unique identifier for this event.
            sig { returns(String) }
            attr_accessor :id

            # What the agent should produce. Copied from the input event.
            sig { returns(String) }
            attr_accessor :description

            # Evaluate-then-revise cycles before giving up. Null when the input event set
            # none.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :max_iterations

            # Server-generated `outc_` ID for this outcome. Referenced by
            # `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.
            sig { returns(String) }
            attr_accessor :outcome_id

            # The arrival time while the outcome waits, then the time the server processed the
            # event.
            sig { returns(Time) }
            attr_accessor :processed_at

            # How to grade the outcome.
            sig do
              returns(
                Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent::Rubric::Variants
              )
            end
            attr_accessor :rubric

            # The caller that sent this event. Null when no sender was recorded.
            sig do
              returns(
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                )
              )
            end
            attr_accessor :sent_by

            sig { returns(Symbol) }
            attr_accessor :type

            # A stored `user.define_outcome` event. It holds the server-generated `outcome_id`
            # that the `span.outcome_evaluation_*` events reference. Amazon Bedrock does not
            # support outcomes: a request that sends this event fails with a 400 error. When
            # the error has details, `error.details.error_code` is
            # `feature_unsupported_on_platform`.
            sig do
              params(
                id: String,
                description: String,
                max_iterations: T.nilable(Integer),
                outcome_id: String,
                processed_at: Time,
                rubric:
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsFileRubric::OrHash,
                    Anthropic::Beta::Sessions::BetaManagedAgentsTextRubric::OrHash
                  ),
                sent_by:
                  T.nilable(
                    T.any(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor::OrHash,
                      Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor::OrHash
                    )
                  ),
                type: Symbol
              ).returns(T.attached_class)
            end
            def self.new(
              # Unique identifier for this event.
              id:,
              # What the agent should produce. Copied from the input event.
              description:,
              # Evaluate-then-revise cycles before giving up. Null when the input event set
              # none.
              max_iterations:,
              # Server-generated `outc_` ID for this outcome. Referenced by
              # `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.
              outcome_id:,
              # The arrival time while the outcome waits, then the time the server processed the
              # event.
              processed_at:,
              # How to grade the outcome.
              rubric:,
              # The caller that sent this event. Null when no sender was recorded.
              sent_by:,
              type: :"user.define_outcome"
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  description: String,
                  max_iterations: T.nilable(Integer),
                  outcome_id: String,
                  processed_at: Time,
                  rubric:
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent::Rubric::Variants,
                  sent_by:
                    T.nilable(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
                    ),
                  type: Symbol
                }
              )
            end
            def to_hash
            end

            # How to grade the outcome.
            module Rubric
              extend Anthropic::Internal::Type::Union

              Variants =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Sessions::BetaManagedAgentsFileRubric,
                    Anthropic::Beta::Sessions::BetaManagedAgentsTextRubric
                  )
                end

              module Type
                extend Anthropic::Internal::Type::Enum

                TaggedSymbol =
                  T.type_alias do
                    T.all(
                      Symbol,
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent::Rubric::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                FILE =
                  T.let(
                    :file,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent::Rubric::Type::TaggedSymbol
                  )
                TEXT =
                  T.let(
                    :text,
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent::Rubric::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent::Rubric::Type::TaggedSymbol
                    ]
                  )
                end
                def self.values
                end
              end

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent::Rubric::Variants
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
                    Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent::Rubric::Type::OrSymbol,
                  file_id: String,
                  content: String
                ).returns(
                  Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent::Rubric::Variants
                )
              end
              def self.new(
                type:,
                # ID of the rubric file.
                file_id: nil,
                # Rubric content. Plain text or markdown — the grader treats it as freeform text.
                content: nil
              )
              end
            end
          end
        end
      end
    end
  end
end
