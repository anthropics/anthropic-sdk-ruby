# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module UserProfiles
        class BetaEligibilityListFile < Anthropic::Internal::Type::BaseModel
          # @!attribute sha256
          #   The SHA-256 of the file's bytes, as 64 lowercase hexadecimal characters.
          #
          #   @return [String]
          required :sha256, String

          # @!attribute size_bytes
          #   The file's length in bytes.
          #
          #   @return [Integer]
          required :size_bytes, Integer

          # @!method initialize(sha256:, size_bytes:)
          #   The length and hash of a version's file: of the file itself, not of a compressed
          #   transfer.
          #
          #   @param sha256 [String] The SHA-256 of the file's bytes, as 64 lowercase hexadecimal characters.
          #
          #   @param size_bytes [Integer] The file's length in bytes.
        end
      end
    end
  end
end
