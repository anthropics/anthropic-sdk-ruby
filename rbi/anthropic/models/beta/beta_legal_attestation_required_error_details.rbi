# typed: strong

module Anthropic
  module Models
    BetaLegalAttestationRequiredErrorDetails =
      Beta::BetaLegalAttestationRequiredErrorDetails

    module Beta
      class BetaLegalAttestationRequiredErrorDetails < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaLegalAttestationRequiredErrorDetails,
              Anthropic::Internal::AnyHash
            )
          end

        sig { returns(Symbol) }
        attr_accessor :error_code

        # The organization must accept legal terms each time it enables a connector, which
        # only a signed-in owner can do, so the connector cannot be enabled through this
        # API. An owner who enables it in claude.ai approves the Connector Request.
        sig { params(error_code: Symbol).returns(T.attached_class) }
        def self.new(error_code: :legal_attestation_required)
        end

        sig { override.returns({ error_code: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
