# typed: strong

module Anthropic
  module Models
    module Beta
      module UserProfiles
        class BetaEligibilityListFile < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::UserProfiles::BetaEligibilityListFile,
                Anthropic::Internal::AnyHash
              )
            end

          # The SHA-256 of the file's bytes, as 64 lowercase hexadecimal characters.
          sig { returns(String) }
          attr_accessor :sha256

          # The file's length in bytes.
          sig { returns(Integer) }
          attr_accessor :size_bytes

          # The length and hash of a version's file: of the file itself, not of a compressed
          # transfer.
          sig do
            params(sha256: String, size_bytes: Integer).returns(
              T.attached_class
            )
          end
          def self.new(
            # The SHA-256 of the file's bytes, as 64 lowercase hexadecimal characters.
            sha256:,
            # The file's length in bytes.
            size_bytes:
          )
          end

          sig { override.returns({ sha256: String, size_bytes: Integer }) }
          def to_hash
          end
        end
      end
    end
  end
end
