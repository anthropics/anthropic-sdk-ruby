# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        module MemoryStores
          # Who wrote a memory version. A write through a memory tool is a `session_actor`.
          # A write through the API is the caller, with the fields `created_by` has on a
          # memory store. Treat a `type` you don't know as an unknown writer.
          module BetaManagedAgentsBedrockMemoryActor
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockSessionActor,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SESSION_ACTOR =
                T.let(
                  :session_actor,
                  Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor::Type::TaggedSymbol
                )
              PERSON_ACTOR =
                T.let(
                  :person_actor,
                  Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor::Type::TaggedSymbol
                )
              ROLE_ACTOR =
                T.let(
                  :role_actor,
                  Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor::Type::TaggedSymbol
                )
              IAM_USER_ACTOR =
                T.let(
                  :iam_user_actor,
                  Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor::Type::TaggedSymbol
                )
              ROOT_USER_ACTOR =
                T.let(
                  :root_user_actor,
                  Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor::Variants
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
                  Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor::Type::OrSymbol,
                session_id: String,
                session_thread_id: String,
                tool_use_id: String,
                issuer: String,
                subject: String,
                arn: String,
                role_id: String,
                iam_user_id: String
              ).returns(
                Anthropic::Beta::Bedrock::MemoryStores::BetaManagedAgentsBedrockMemoryActor::Variants
              )
            end
            def self.new(
              type:,
              # ID of the session (`sesn_...`).
              session_id: nil,
              # ID of the thread whose agent made the call (`sthr_...`).
              session_thread_id: nil,
              # The `id` of the call's `agent.tool_use` event (`sevt_...`).
              tool_use_id: nil,
              # The person's identity provider.
              issuer: nil,
              # The person's subject at that identity provider.
              subject: nil,
              # The IAM role's ARN.
              arn: nil,
              # The IAM role's unique ID.
              role_id: nil,
              # The IAM user's unique ID.
              iam_user_id: nil
            )
            end
          end
        end
      end
    end
  end
end
