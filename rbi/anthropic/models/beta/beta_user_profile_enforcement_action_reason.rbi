# typed: strong

module Anthropic
  module Models
    BetaUserProfileEnforcementActionReason =
      Beta::BetaUserProfileEnforcementActionReason

    module Beta
      # Why Anthropic placed this enforcement action: `unsupported_region`,
      # `fraud_or_abuse`, `high_harm`, `usage_policy_violation`, `account_compromise` or
      # `unspecified`. More values may be added; read a value you do not recognize as
      # `unspecified`.
      module BetaUserProfileEnforcementActionReason
        extend Anthropic::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              Anthropic::Beta::BetaUserProfileEnforcementActionReason
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        UNSUPPORTED_REGION =
          T.let(
            :unsupported_region,
            Anthropic::Beta::BetaUserProfileEnforcementActionReason::TaggedSymbol
          )
        FRAUD_OR_ABUSE =
          T.let(
            :fraud_or_abuse,
            Anthropic::Beta::BetaUserProfileEnforcementActionReason::TaggedSymbol
          )
        HIGH_HARM =
          T.let(
            :high_harm,
            Anthropic::Beta::BetaUserProfileEnforcementActionReason::TaggedSymbol
          )
        USAGE_POLICY_VIOLATION =
          T.let(
            :usage_policy_violation,
            Anthropic::Beta::BetaUserProfileEnforcementActionReason::TaggedSymbol
          )
        ACCOUNT_COMPROMISE =
          T.let(
            :account_compromise,
            Anthropic::Beta::BetaUserProfileEnforcementActionReason::TaggedSymbol
          )
        UNSPECIFIED =
          T.let(
            :unspecified,
            Anthropic::Beta::BetaUserProfileEnforcementActionReason::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Anthropic::Beta::BetaUserProfileEnforcementActionReason::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
