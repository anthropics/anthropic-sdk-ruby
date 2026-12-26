# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        # The caller that made a request: a person, an IAM role, an IAM user or an AWS
        # account's root user. Treat a `type` you don't know as an unknown caller.
        module BetaManagedAgentsCallerIdentity
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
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
                  Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PERSON_ACTOR =
              T.let(
                :person_actor,
                Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Type::TaggedSymbol
              )
            ROLE_ACTOR =
              T.let(
                :role_actor,
                Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Type::TaggedSymbol
              )
            IAM_USER_ACTOR =
              T.let(
                :iam_user_actor,
                Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Type::TaggedSymbol
              )
            ROOT_USER_ACTOR =
              T.let(
                :root_user_actor,
                Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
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
                Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Type::OrSymbol,
              issuer: String,
              subject: String,
              arn: String,
              role_id: String,
              iam_user_id: String
            ).returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Variants
            )
          end
          def self.new(
            type:,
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
