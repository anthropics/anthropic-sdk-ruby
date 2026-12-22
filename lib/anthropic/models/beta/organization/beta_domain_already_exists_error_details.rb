# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDomainAlreadyExistsErrorDetails < Anthropic::Internal::Type::BaseModel
          # @!attribute domain_id
          #   That Bundle Domain's identifier, starting with `apr_`.
          #
          #   @return [String]
          required :domain_id, String

          # @!attribute error_code
          #
          #   @return [Symbol, :domain_already_exists]
          required :error_code, const: :domain_already_exists

          # @!method initialize(domain_id:, error_code: :domain_already_exists)
          #   Another Bundle Domain of the Bundle has the same `match` and `action`.
          #
          #   @param domain_id [String] That Bundle Domain's identifier, starting with `apr_`.
          #
          #   @param error_code [Symbol, :domain_already_exists]
        end
      end
    end
  end
end
