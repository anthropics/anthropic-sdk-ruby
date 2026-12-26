# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistTooManyChangesErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute added
          #   The number of ranges the request adds.
          #
          #   @return [Integer]
          required :added, Integer

          # @!attribute error_code
          #
          #   @return [Symbol, :ip_allowlist_too_many_changes]
          required :error_code, const: :ip_allowlist_too_many_changes

          # @!attribute max_changes
          #   The most changes one request can make.
          #
          #   @return [Integer]
          required :max_changes, Integer

          # @!attribute removed
          #   The number of ranges the request removes.
          #
          #   @return [Integer]
          required :removed, Integer

          # @!method initialize(added:, max_changes:, removed:, error_code: :ip_allowlist_too_many_changes)
          #   The request adds and removes more ranges than one request can. Make the change
          #   over several requests.
          #
          #   @param added [Integer] The number of ranges the request adds.
          #
          #   @param max_changes [Integer] The most changes one request can make.
          #
          #   @param removed [Integer] The number of ranges the request removes.
          #
          #   @param error_code [Symbol, :ip_allowlist_too_many_changes]
        end
      end
    end
  end
end
