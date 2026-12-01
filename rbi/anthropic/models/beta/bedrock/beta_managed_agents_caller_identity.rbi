# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        # The caller that made a request: a person or an IAM role.
        module BetaManagedAgentsCallerIdentity
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor,
                Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor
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
              role_id: String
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
            role_id: nil
          )
          end
        end
      end
    end
  end
end
