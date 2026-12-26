# frozen_string_literal: true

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
            #
            # Some parameter documentations has been truncated, see
            # {Anthropic::Models::Beta::Compliance::Review::ItemRetrieveParams} for more
            # details.
            #
            # @overload retrieve(item_id, betas: nil, user_profile_id: nil, request_options: {})
            #
            # @param item_id [String] The ID of the item.
            #
            # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Optional header to specify the beta version(s) you want to use.
            #
            # @param user_profile_id [String] The ID of the user profile that the message was recorded with (`uprof_...`).
            #
            # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [Anthropic::Models::Beta::Compliance::Review::BetaComplianceReviewItem]
            #
            # @see Anthropic::Models::Beta::Compliance::Review::ItemRetrieveParams
            def retrieve(item_id, params = {})
              parsed, options =
                Anthropic::Beta::Compliance::Review::ItemRetrieveParams.dump_request(params, :item_id)
              @client.request(
                qualifiers: {beta: "true"},
                span_name: Anthropic::Internal::Tracing::SpanName::COMPLIANCE_REVIEW_ITEMS_RETRIEVE,
                span_attributes: {"anthropic.compliance.review.item.id" => item_id},
                span_route: "/v1/compliance/review/items/{item_id}",
                method: :get,
                path: ["v1/compliance/review/items/%1$s", item_id],
                headers: parsed.transform_keys(
                  betas: "anthropic-beta", user_profile_id: "anthropic-user-profile-id"
                ),
                model: Anthropic::Beta::Compliance::Review::BetaComplianceReviewItem,
                options: options
              )
            end

            # @api private
            #
            # @param client [Anthropic::Client]
            def initialize(client:)
              @client = client
            end
          end
        end
      end
    end
  end
end
