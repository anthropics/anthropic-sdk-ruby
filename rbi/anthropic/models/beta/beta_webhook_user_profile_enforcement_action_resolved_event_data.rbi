# typed: strong

module Anthropic
  module Models
    BetaWebhookUserProfileEnforcementActionResolvedEventData =
      Beta::BetaWebhookUserProfileEnforcementActionResolvedEventData

    module Beta
      class BetaWebhookUserProfileEnforcementActionResolvedEventData < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaWebhookUserProfileEnforcementActionResolvedEventData,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        # session event.
        #
        # ID of the resource named by the prefix of `type`.
        sig { returns(String) }
        attr_accessor :id

        # ID (`enac_...`) of the enforcement action that was opened or resolved.
        sig { returns(String) }
        attr_accessor :enforcement_action_id

        sig { returns(String) }
        attr_accessor :organization_id

        sig { returns(Symbol) }
        attr_accessor :type

        # ID of the user profile the enforcement action is on.
        sig { returns(String) }
        attr_accessor :user_profile_id

        sig do
          params(
            id: String,
            enforcement_action_id: String,
            organization_id: String,
            user_profile_id: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the resource named by the prefix of `type`.
          id:,
          # ID (`enac_...`) of the enforcement action that was opened or resolved.
          enforcement_action_id:,
          organization_id:,
          # ID of the user profile the enforcement action is on.
          user_profile_id:,
          type: :"user_profile.enforcement_action_resolved"
        )
        end

        sig do
          override.returns(
            {
              id: String,
              enforcement_action_id: String,
              organization_id: String,
              type: Symbol,
              user_profile_id: String
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
