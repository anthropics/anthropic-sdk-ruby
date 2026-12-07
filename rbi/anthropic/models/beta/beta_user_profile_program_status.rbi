# typed: strong

module Anthropic
  module Models
    BetaUserProfileProgramStatus = Beta::BetaUserProfileProgramStatus

    module Beta
      # A user profile's status in a program. Each program's `status` field says what
      # the values mean there.
      module BetaUserProfileProgramStatus
        extend Anthropic::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Anthropic::Beta::BetaUserProfileProgramStatus)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        # The profile is in the program.
        ACTIVE =
          T.let(
            :active,
            Anthropic::Beta::BetaUserProfileProgramStatus::TaggedSymbol
          )

        # The profile is not in the program yet, and something is still awaited.
        PENDING =
          T.let(
            :pending,
            Anthropic::Beta::BetaUserProfileProgramStatus::TaggedSymbol
          )

        # The profile is not in the program and nothing is awaited: Anthropic has declined, or has withdrawn an earlier approval.
        REJECTED =
          T.let(
            :rejected,
            Anthropic::Beta::BetaUserProfileProgramStatus::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              Anthropic::Beta::BetaUserProfileProgramStatus::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
