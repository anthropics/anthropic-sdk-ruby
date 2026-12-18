# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaNoStorageParam < Anthropic::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :none]
          required :type, const: :none

          # @!method initialize(type: :none)
          #   The organization's zero data retention applies. For `safeguards_storage` only.
          #
          #   @param type [Symbol, :none]
        end
      end
    end
  end
end
