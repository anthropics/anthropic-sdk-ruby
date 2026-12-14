# typed: strong

module Anthropic
  module Models
    module Organization
      module PluginOwner
        extend Anthropic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Anthropic::Organization::PluginOwnerOrganization,
              Anthropic::Organization::PluginOwnerUser
            )
          end

        module Type
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Organization::PluginOwner::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ORGANIZATION =
            T.let(
              :organization,
              Anthropic::Organization::PluginOwner::Type::TaggedSymbol
            )
          USER =
            T.let(
              :user,
              Anthropic::Organization::PluginOwner::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Anthropic::Organization::PluginOwner::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        sig do
          override.returns(
            T::Array[Anthropic::Organization::PluginOwner::Variants]
          )
        end
        def self.variants
        end

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        sig do
          params(
            type: Anthropic::Organization::PluginOwner::Type::OrSymbol,
            user_id: String
          ).returns(Anthropic::Organization::PluginOwner::Variants)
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
