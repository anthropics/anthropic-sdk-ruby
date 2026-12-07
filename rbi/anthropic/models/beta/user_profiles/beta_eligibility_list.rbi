# typed: strong

module Anthropic
  module Models
    module Beta
      module UserProfiles
        class BetaEligibilityList < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::UserProfiles::BetaEligibilityList,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier for this version, prefixed `elst_`. Each version of a list has
          # a new one.
          sig { returns(String) }
          attr_accessor :id

          # When Anthropic published this version, in RFC 3339 format.
          sig { returns(Time) }
          attr_accessor :created_at

          # The length and hash of this version's file, for checking a downloaded copy.
          sig do
            returns(Anthropic::Beta::UserProfiles::BetaEligibilityListFile)
          end
          attr_reader :file

          sig do
            params(
              file:
                Anthropic::Beta::UserProfiles::BetaEligibilityListFile::OrHash
            ).void
          end
          attr_writer :file

          # The policy attestation key that names this version's list.
          sig { returns(String) }
          attr_accessor :policy

          # Object type. Always `eligibility_list`.
          sig { returns(Symbol) }
          attr_accessor :type

          # One version of an eligibility list: the organizations that Anthropic has
          # determined meet the definition in one of its policies. Each version is complete,
          # is one file, and never changes.
          sig do
            params(
              id: String,
              created_at: Time,
              file:
                Anthropic::Beta::UserProfiles::BetaEligibilityListFile::OrHash,
              policy: String,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier for this version, prefixed `elst_`. Each version of a list has
            # a new one.
            id:,
            # When Anthropic published this version, in RFC 3339 format.
            created_at:,
            # The length and hash of this version's file, for checking a downloaded copy.
            file:,
            # The policy attestation key that names this version's list.
            policy:,
            # Object type. Always `eligibility_list`.
            type: :eligibility_list
          )
          end

          sig do
            override.returns(
              {
                id: String,
                created_at: Time,
                file: Anthropic::Beta::UserProfiles::BetaEligibilityListFile,
                policy: String,
                type: Symbol
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
