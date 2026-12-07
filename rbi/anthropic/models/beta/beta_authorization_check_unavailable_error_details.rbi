# typed: strong

module Anthropic
  module Models
    BetaAuthorizationCheckUnavailableErrorDetails =
      Beta::BetaAuthorizationCheckUnavailableErrorDetails

    module Beta
      class BetaAuthorizationCheckUnavailableErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaAuthorizationCheckUnavailableErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # One of the organization's approvals from Anthropic could not be read right now,
        # so nothing was done. Retry, after the `Retry-After` delay if the response gives
        # one.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :authorization_check_unavailable)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
