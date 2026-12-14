# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginOwner
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaPluginOwnerOrganization,
                Anthropic::Beta::Organization::BetaPluginOwnerUser
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Organization::BetaPluginOwner::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ORGANIZATION =
              T.let(
                :organization,
                Anthropic::Beta::Organization::BetaPluginOwner::Type::TaggedSymbol
              )
            USER =
              T.let(
                :user,
                Anthropic::Beta::Organization::BetaPluginOwner::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Organization::BetaPluginOwner::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[Anthropic::Beta::Organization::BetaPluginOwner::Variants]
            )
          end
          def self.variants
          end

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          sig do
            params(
              type:
                Anthropic::Beta::Organization::BetaPluginOwner::Type::OrSymbol,
              user_id: String
            ).returns(Anthropic::Beta::Organization::BetaPluginOwner::Variants)
          end
          def self.new(
            type:,
            # The member's User ID.
            user_id: nil
          )
          end
        end
      end
    end
  end
end
