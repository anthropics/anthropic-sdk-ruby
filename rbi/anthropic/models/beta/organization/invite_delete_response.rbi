# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class InviteDeleteResponse < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Models::Beta::Organization::InviteDeleteResponse,
                Anthropic::Internal::AnyHash
              )
            end

          # @deprecated Use `invite_id` instead; `id` always has the same value.
          #
          # ID of the Invite.
          sig { returns(String) }
          attr_accessor :id

          # ID of the Invite.
          sig { returns(String) }
          attr_accessor :invite_id

          # Deleted object type.
          #
          # For Invites, this is always `"invite_deleted"`.
          sig { returns(Symbol) }
          attr_accessor :type

          sig do
            params(id: String, invite_id: String, type: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # ID of the Invite.
            id:,
            # ID of the Invite.
            invite_id:,
            # Deleted object type.
            #
            # For Invites, this is always `"invite_deleted"`.
            type: :invite_deleted
          )
          end

          sig do
            override.returns({ id: String, invite_id: String, type: Symbol })
          end
          def to_hash
          end
        end
      end
    end
  end
end
