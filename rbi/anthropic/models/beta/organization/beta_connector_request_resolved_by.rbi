# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaConnectorRequestResolvedBy
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaConnectorUserActor,
                Anthropic::Beta::Organization::BetaConnectorAPIActor
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            USER_ACTOR =
              T.let(
                :user_actor,
                Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy::Type::TaggedSymbol
              )
            API_ACTOR =
              T.let(
                :api_actor,
                Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy::Variants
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
                Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy::Type::OrSymbol,
              email_address: T.nilable(String),
              name: T.nilable(String),
              user_id: String,
              api_key_id: String
            ).returns(
              Anthropic::Beta::Organization::BetaConnectorRequestResolvedBy::Variants
            )
          end
          def self.new(
            type:,
            # The member's email address; null if the account was deleted.
            email_address: nil,
            # The member's full name; null if not set or the account was deleted.
            name: nil,
            # Tagged ID of the user (`user_` prefix).
            user_id: nil,
            # Tagged ID of the API key (`apikey_` prefix).
            api_key_id: nil
          )
          end
        end
      end
    end
  end
end
