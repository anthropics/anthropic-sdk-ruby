# typed: strong

module Anthropic
  module Models
    BetaEnvironmentDeleteResponse = Beta::BetaEnvironmentDeleteResponse

    module Beta
      class BetaEnvironmentDeleteResponse < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaEnvironmentDeleteResponse,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use `environment_id` instead; `id` always has the same value.
        #
        # Environment identifier
        sig { returns(String) }
        attr_accessor :id

        # Environment identifier
        sig { returns(String) }
        attr_accessor :environment_id

        # The type of response
        sig { returns(Symbol) }
        attr_accessor :type

        # Response after deleting an environment.
        sig do
          params(id: String, environment_id: String, type: Symbol).returns(
            T.attached_class
          )
        end
        def self.new(
          # Environment identifier
          id:,
          # Environment identifier
          environment_id:,
          # The type of response
          type: :environment_deleted
        )
        end

        sig do
          override.returns({ id: String, environment_id: String, type: Symbol })
        end
        def to_hash
        end
      end
    end
  end
end
