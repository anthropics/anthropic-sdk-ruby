# typed: strong

module Anthropic
  module Models
    class APIKeyRequesterUnconfirmedErrorDetails < Anthropic::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            Anthropic::APIKeyRequesterUnconfirmedErrorDetails,
            Anthropic::Internal::AnyHash
          )
        end

      sig { returns(Symbol) }
      attr_accessor :error_code

      # The API could not confirm that this request came from your organization, so it
      # refused a change to an API key. If you were updating an API key, the key did not
      # change. If you were archiving a service account, it is archived, but some of its
      # API keys are not. If you were removing a user, they are still a member, but they
      # may be signed out and some of their API keys may be turned off. It is safe to
      # send the same request again. If the error continues, contact Anthropic support
      # and give them the `request_id` from this response.
      sig { params(error_code: Symbol).returns(T.attached_class) }
      def self.new(error_code: :api_key_requester_unconfirmed)
      end

      sig { override.returns({ error_code: Symbol }) }
      def to_hash
      end
    end
  end
end
