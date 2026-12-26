# typed: strong

module Anthropic
  module Models
    BetaUserProfileEnforcementActionNextStep =
      Beta::BetaUserProfileEnforcementActionNextStep

    module Beta
      # The next step on this enforcement action: `verify` means the end user can clear
      # the action by passing an identity check. More values may be added; read a value
      # you do not recognize as `null`.
      module BetaUserProfileEnforcementActionNextStep
        extend Anthropic::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Anthropic::Beta::BetaUserProfileEnforcementActionNextStep
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        VERIFY =
          T.let(
            :verify,
            Anthropic::Beta::BetaUserProfileEnforcementActionNextStep::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Anthropic::Beta::BetaUserProfileEnforcementActionNextStep::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
