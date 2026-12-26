# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaTooManyConnectorsErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute error_code
          #
          #   @return [Symbol, :too_many_connectors]
          required :error_code, const: :too_many_connectors

          # @!method initialize(error_code: :too_many_connectors)
          #   The organization has more connectors than this endpoint can list or, with the
          #   `enabled` filter, more connector tool restrictions than it can filter by, and
          #   retrying will not help. The message says whether listing without `enabled` will.
          #
          #   @param error_code [Symbol, :too_many_connectors]
        end
      end
    end
  end
end
