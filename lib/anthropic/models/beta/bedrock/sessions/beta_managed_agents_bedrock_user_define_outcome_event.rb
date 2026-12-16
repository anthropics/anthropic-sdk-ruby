# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        module Sessions
          class BetaManagedAgentsBedrockUserDefineOutcomeEvent < Anthropic::Internal::Type::BaseModel
            # @!attribute id
            #   Unique identifier for this event.
            #
            #   @return [String]
            required :id, String

            # @!attribute description
            #   What the agent should produce. Copied from the input event.
            #
            #   @return [String]
            required :description, String

            # @!attribute max_iterations
            #   Evaluate-then-revise cycles before giving up. Null when the input event set
            #   none.
            #
            #   @return [Integer, nil]
            required :max_iterations, Integer, nil?: true

            # @!attribute outcome_id
            #   Server-generated `outc_` ID for this outcome. Referenced by
            #   `span.outcome_evaluation_*` events and the session's `outcome_evaluations` list.
            #
            #   @return [String]
            required :outcome_id, String

            # @!attribute processed_at
            #   The arrival time while the outcome waits, then the time the server processed the
            #   event.
            #
            #   @return [Time]
            required :processed_at, Time

            # @!attribute rubric
            #   How to grade the outcome.
            #
            #   @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileRubric, Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextRubric]
            required :rubric,
                     union: -> {
                       Anthropic::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent::Rubric
                     }

            # @!attribute sent_by
            #   The caller that sent this event. Null when no sender was recorded.
            #
            #   @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil]
            required :sent_by,
                     union: -> { Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity },
                     nil?: true

            # @!attribute type
            #
            #   @return [Symbol, :"user.define_outcome"]
            required :type, const: :"user.define_outcome"

            # @!method initialize(id:, description:, max_iterations:, outcome_id:, processed_at:, rubric:, sent_by:, type: :"user.define_outcome")
            #   A stored `user.define_outcome` event. It holds the server-generated `outcome_id`
            #   that the `span.outcome_evaluation_*` events reference. Amazon Bedrock does not
            #   support outcomes: a request that sends this event fails with a 400 error. When
            #   the error has details, `error.details.error_code` is
            #   `feature_unsupported_on_platform`.
            #
            #   Some parameter documentations has been truncated, see
            #   {Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent}
            #   for more details.
            #
            #   @param id [String] Unique identifier for this event.
            #
            #   @param description [String] What the agent should produce. Copied from the input event.
            #
            #   @param max_iterations [Integer, nil] Evaluate-then-revise cycles before giving up.
            #
            #   @param outcome_id [String] Server-generated `outc_` ID for this outcome.
            #
            #   @param processed_at [Time] The arrival time while the outcome waits, then the time the server processed…
            #
            #   @param rubric [Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileRubric, Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextRubric] How to grade the outcome.
            #
            #   @param sent_by [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor, nil] The caller that sent this event. Null when no sender was recorded.
            #
            #   @param type [Symbol, :"user.define_outcome"]

            # How to grade the outcome.
            #
            # @see Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent#rubric
            module Rubric
              extend Anthropic::Internal::Type::Union

              discriminator :type

              # Rubric referenced by a file uploaded via the Files API.
              variant :file, -> { Anthropic::Beta::Sessions::BetaManagedAgentsFileRubric }

              # Rubric content provided inline as text.
              variant :text, -> { Anthropic::Beta::Sessions::BetaManagedAgentsTextRubric }

              module Type
                extend Anthropic::Internal::Type::Enum

                FILE = :file
                TEXT = :text

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @!method self.variants
              #   @return [Array(Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileRubric, Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextRubric)]

              # Creates a new instance of the variant class whose `type` matches the given
              # value, passing the remaining arguments to its constructor.
              #
              # @param type [Symbol, Anthropic::Models::Beta::Bedrock::Sessions::BetaManagedAgentsBedrockUserDefineOutcomeEvent::Rubric::Type, String]
              #
              # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
              #
              #   @option args [String] :file_id ID of the rubric file.
              #
              #   @option args [String] :content Rubric content. Plain text or markdown — the grader treats it as freeform text.
              #
              # @raise [ArgumentError]
              # @return [Anthropic::Models::Beta::Sessions::BetaManagedAgentsFileRubric, Anthropic::Models::Beta::Sessions::BetaManagedAgentsTextRubric]
              def self.new(type:, **args)
                case type.to_sym
                when :file
                  Anthropic::Beta::Sessions::BetaManagedAgentsFileRubric.new(**args)
                when :text
                  Anthropic::Beta::Sessions::BetaManagedAgentsTextRubric.new(**args)
                else
                  raise ArgumentError, "unknown type: #{type}"
                end
              end
            end
          end
        end
      end
    end
  end
end
