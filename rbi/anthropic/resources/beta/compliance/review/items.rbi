# typed: strong

module Anthropic
  module Resources
    class Beta
      class Compliance
        class Review
          class Items
            # Get a message that Anthropic flagged for your organization to review, including
            # its request and response. If the message was recorded with a user profile, send
            # the profile's ID in the `anthropic-user-profile-id` header.
            #
            # In a Claude Console organization, use an OAuth token with the
            # `flagged_messages:read` scope. Its user or service account must have the Admin
            # role.
            #
            # For a Compliance Access Key, use the `read:compliance_review_items` scope. If
            # the key belongs to a parent organization or to an organization under one, you
            # can use `read:compliance_user_data` or `read:org_audit` instead.
            #
            # You'll get the same 404 whether the message doesn't exist, isn't flagged or
            # can't be read with your credential. You may also get a 404 if a flagged message
            # is outside your credential's organization or belongs to your end customer's user
            # profile or Workspace.
            #
            # If your encryption key or storage bucket refuses the read, you'll get a 400 with
            # `error.details.error_code` set to `cmek_key_disabled`,
            # `storage_bucket_unreadable` or `customer_storage_refusal_unattributed`.
            sig do
              params(
                item_id: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                user_profile_id: String,
                request_options: Anthropic::RequestOptions::OrHash
              ).returns(
                Anthropic::Beta::Compliance::Review::BetaComplianceReviewItem
              )
            end
            def retrieve(
              # The ID of the item. For a message, its ID as the client received it or as a
              # review case lists it, such as `msg_...`.
              item_id,
              # Optional header to specify the beta version(s) you want to use.
              betas: nil,
              # The ID of the user profile that the message was recorded with (`uprof_...`).
              # Send it for a message recorded with a user profile, and leave it out for a
              # message recorded with none.
              user_profile_id: nil,
              request_options: {}
            )
            end

            # @api private
            sig { params(client: Anthropic::Client).returns(T.attached_class) }
            def self.new(client:)
            end
          end
        end
      end
    end
  end
end
