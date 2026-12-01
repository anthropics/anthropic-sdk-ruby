# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsPersonActor < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor,
                Anthropic::Internal::AnyHash
              )
            end

          # The person's identity provider.
          sig { returns(String) }
          attr_accessor :issuer

          # The person's subject at that identity provider.
          sig { returns(String) }
          attr_accessor :subject

          sig { returns(Symbol) }
          attr_accessor :type

          # A person who signed in through an identity provider.
          sig do
            params(issuer: String, subject: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # The person's identity provider.
            issuer:,
            # The person's subject at that identity provider.
            subject:,
            type: :person_actor
          )
          end

          sig do
            override.returns({ issuer: String, subject: String, type: Symbol })
          end
          def to_hash
          end
        end
      end
    end
  end
end
