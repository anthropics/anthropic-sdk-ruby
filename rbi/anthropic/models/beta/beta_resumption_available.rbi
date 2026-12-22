# typed: strong

module Anthropic
  module Models
    BetaResumptionAvailable = Beta::BetaResumptionAvailable

    module Beta
      class BetaResumptionAvailable < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaResumptionAvailable,
              Anthropic::Internal::AnyHash
            )
          end

        # Opaque token that continues the turn. Send the request again with the response's
        # content at the end of `messages` in an `assistant` message, and `resumption` set
        # to `{"type": "enabled", "token": "..."}`, using this value as the token.
        #
        # Store the token and send it back unchanged, within 24 hours. It can be far
        # larger than the rest of the response, and its size and encoding can change.
        sig { returns(String) }
        attr_accessor :token

        sig { returns(Symbol) }
        attr_accessor :type

        # This stop has a token.
        sig { params(token: String, type: Symbol).returns(T.attached_class) }
        def self.new(
          # Opaque token that continues the turn. Send the request again with the response's
          # content at the end of `messages` in an `assistant` message, and `resumption` set
          # to `{"type": "enabled", "token": "..."}`, using this value as the token.
          #
          # Store the token and send it back unchanged, within 24 hours. It can be far
          # larger than the rest of the response, and its size and encoding can change.
          token:,
          type: :available
        )
        end

        sig { override.returns({ token: String, type: Symbol }) }
        def to_hash
        end
      end
    end
  end
end
