# typed: strong

module Anthropic
  module Models
    BetaUserProfileCyberTier = Beta::BetaUserProfileCyberTier

    module Beta
      class BetaUserProfileCyberTier < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaUserProfileCyberTier,
              Anthropic::Internal::AnyHash
            )
          end

        # `active` when the tier applies to the profile, otherwise `inactive`. The
        # response does not say why a tier is `inactive`: it can be in review, declined,
        # withdrawn, never applied for, or approved but not applied to this profile.
        sig do
          returns(
            Anthropic::Beta::BetaUserProfileCyberTier::Status::TaggedSymbol
          )
        end
        attr_accessor :status

        # One tier of the Cyber Verification Program.
        sig do
          params(
            status: Anthropic::Beta::BetaUserProfileCyberTier::Status::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # `active` when the tier applies to the profile, otherwise `inactive`. The
          # response does not say why a tier is `inactive`: it can be in review, declined,
          # withdrawn, never applied for, or approved but not applied to this profile.
          status:
        )
        end

        sig do
          override.returns(
            {
              status:
                Anthropic::Beta::BetaUserProfileCyberTier::Status::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        # `active` when the tier applies to the profile, otherwise `inactive`. The
        # response does not say why a tier is `inactive`: it can be in review, declined,
        # withdrawn, never applied for, or approved but not applied to this profile.
        module Status
          extend Anthropic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Anthropic::Beta::BetaUserProfileCyberTier::Status)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACTIVE =
            T.let(
              :active,
              Anthropic::Beta::BetaUserProfileCyberTier::Status::TaggedSymbol
            )
          INACTIVE =
            T.let(
              :inactive,
              Anthropic::Beta::BetaUserProfileCyberTier::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::BetaUserProfileCyberTier::Status::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
