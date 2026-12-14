# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginActor
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaPluginUserActor,
                Anthropic::Beta::Organization::BetaPluginAPIActor
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::BetaPluginActor::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            USER_ACTOR =
              T.let(
                :user_actor,
                Anthropic::Beta::Organization::BetaPluginActor::Type::TaggedSymbol
              )
            API_ACTOR =
              T.let(
                :api_actor,
                Anthropic::Beta::Organization::BetaPluginActor::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaPluginActor::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[Anthropic::Beta::Organization::BetaPluginActor::Variants]
            )
          end
          def self.variants
          end

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          sig do
            params(
              type:
                Anthropic::Beta::Organization::BetaPluginActor::Type::OrSymbol,
              email_address: T.nilable(String),
              user_id: String,
              api_key_id: String
            ).returns(Anthropic::Beta::Organization::BetaPluginActor::Variants)
          end
          def self.new(
            type:,
            # The member's email address; may be null, for example when they are no longer a
            # member of the organization.
            email_address: nil,
            # The member's User ID.
            user_id: nil,
            # The key's ID.
            api_key_id: nil
          )
          end
        end
      end
    end
  end
end
