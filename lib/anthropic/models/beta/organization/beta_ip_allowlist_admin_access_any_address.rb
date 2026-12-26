# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistAdminAccessAnyAddress < Anthropic::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, :any_address]
          required :type, const: :any_address

          # @!method initialize(type: :any_address)
          #   People who manage the list may open its settings page from any address.
          #
          #   @param type [Symbol, :any_address]
        end
      end
    end
  end
end
