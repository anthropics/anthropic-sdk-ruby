# typed: strong

module Anthropic
  module Models
    BetaUserProfileEnforcementStatus = Beta::BetaUserProfileEnforcementStatus

    module Beta
      # Anthropic's enforcement status of this profile: `unrestricted`, `pending`,
      # `restricted` or `banned`. More values may be added; read a value you do not
      # recognize as `restricted`.
      module BetaUserProfileEnforcementStatus
        extend Anthropic::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Anthropic::Beta::BetaUserProfileEnforcementStatus)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        UNRESTRICTED =
          T.let(
            :unrestricted,
            Anthropic::Beta::BetaUserProfileEnforcementStatus::TaggedSymbol
          )
        PENDING =
          T.let(
            :pending,
            Anthropic::Beta::BetaUserProfileEnforcementStatus::TaggedSymbol
          )
        RESTRICTED =
          T.let(
            :restricted,
            Anthropic::Beta::BetaUserProfileEnforcementStatus::TaggedSymbol
          )
        BANNED =
          T.let(
            :banned,
            Anthropic::Beta::BetaUserProfileEnforcementStatus::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Anthropic::Beta::BetaUserProfileEnforcementStatus::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
