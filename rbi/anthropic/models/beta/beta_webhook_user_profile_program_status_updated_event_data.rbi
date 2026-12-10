# typed: strong

module Anthropic
  module Models
    BetaWebhookUserProfileProgramStatusUpdatedEventData =
      Beta::BetaWebhookUserProfileProgramStatusUpdatedEventData

    module Beta
      class BetaWebhookUserProfileProgramStatusUpdatedEventData < Anthropic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Beta::BetaWebhookUserProfileProgramStatusUpdatedEventData,
              Anthropic::Internal::AnyHash
            )
          end

        # @deprecated Use the field named for the event's resource instead, such as `session_id` on a
        # session event.
        #
        # ID of the resource named by the prefix of `type`.
        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :organization_id

        sig { returns(Symbol) }
        attr_accessor :type

        # ID of the user profile that triggered the event.
        sig { returns(String) }
        attr_accessor :user_profile_id

        sig do
          params(
            id: String,
            organization_id: String,
            user_profile_id: String,
            type: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the resource named by the prefix of `type`.
          id:,
          organization_id:,
          # ID of the user profile that triggered the event.
          user_profile_id:,
          type: :"user_profile.program_status_updated"
        )
        end

        sig do
          override.returns(
            {
              id: String,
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
