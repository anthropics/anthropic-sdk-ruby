# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class UserProfiles
        class EligibilityLists
          # Read one version of an eligibility list. Only platforms that Anthropic has
          # approved for this can call it.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::UserProfiles::EligibilityListRetrieveParams} for more
          # details.
          #
          # @overload retrieve(eligibility_list_id, betas: nil, workspace_id: nil, request_options: {})
          #
          # @param eligibility_list_id [String] The ID of the version to read (`elst_...`).
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send
          #
          # @param workspace_id [String] Optional header to select the Workspace for this request. The value is a Workspa
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::Beta::UserProfiles::BetaEligibilityListNotFoundError]
          # @raise [Anthropic::Models::Beta::BetaAuthorizationCheckUnavailableError]
          #
          # @return [Anthropic::Models::Beta::UserProfiles::BetaEligibilityList]
          #
          # @see Anthropic::Models::Beta::UserProfiles::EligibilityListRetrieveParams
          def retrieve(eligibility_list_id, params = {})
            parsed, options =
              Anthropic::Beta::UserProfiles::EligibilityListRetrieveParams.dump_request(
                params,
                :eligibility_list_id
              )
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::USER_PROFILES_ELIGIBILITY_LISTS_RETRIEVE,
              span_attributes: {"anthropic.user_profile.eligibility_list.id" => eligibility_list_id},
              span_route: "/v1/user_profiles/eligibility_lists/{eligibility_list_id}",
              method: :get,
              path: ["v1/user_profiles/eligibility_lists/%1$s", eligibility_list_id],
              headers: parsed.transform_keys(betas: "anthropic-beta", workspace_id: "anthropic-workspace-id"),
              model: Anthropic::Beta::UserProfiles::BetaEligibilityList,
              options: {extra_headers: {"anthropic-beta" => "platform-efs-attestation-2026-11-05"}, **options}
            )
          end

          # List the versions of the eligibility list that `policy` names, newest first. To
          # learn whether the newest version has changed from the one you hold, send
          # `limit=1` and compare the `id`. Only platforms that Anthropic has approved for
          # this can call it.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::UserProfiles::EligibilityListListParams} for more
          # details.
          #
          # @overload list(policy:, limit: nil, page: nil, betas: nil, workspace_id: nil, request_options: {})
          #
          # @param policy [String] Query param: The policy attestation key that names the list. A value that names
          #
          # @param limit [Integer] Query param: The maximum number of versions to return, from 1 to 1000. Defaults
          #
          # @param page [String] Query param: The cursor for the page to return, taken from `next_page` in a prev
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
          #
          # @param workspace_id [String] Header param: Optional header to select the Workspace for this request. The valu
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::Beta::BetaAuthorizationCheckUnavailableError]
          #
          # @return [Anthropic::Internal::PageCursor<Anthropic::Models::Beta::UserProfiles::BetaEligibilityList>]
          #
          # @see Anthropic::Models::Beta::UserProfiles::EligibilityListListParams
          def list(params)
            query_params = [:policy, :limit, :page]
            parsed, options = Anthropic::Beta::UserProfiles::EligibilityListListParams.dump_request(params)
            query = Anthropic::Internal::Util.encode_query_params(parsed.slice(*query_params))
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::USER_PROFILES_ELIGIBILITY_LISTS_LIST,
              span_route: "/v1/user_profiles/eligibility_lists",
              span_query: %w[limit page policy],
              method: :get,
              path: "v1/user_profiles/eligibility_lists",
              query: query,
              headers: parsed.except(*query_params).transform_keys(
                betas: "anthropic-beta",
                workspace_id: "anthropic-workspace-id"
              ),
              page: Anthropic::Internal::PageCursor,
              model: Anthropic::Beta::UserProfiles::BetaEligibilityList,
              options: {extra_headers: {"anthropic-beta" => "platform-efs-attestation-2026-11-05"}, **options}
            )
          end

          # Download the file of one version of an eligibility list. Compare the copy's
          # length and SHA-256 with the version's `file.size_bytes` and `file.sha256`, and
          # download again if either differs. Only platforms that Anthropic has approved for
          # this can call it.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::UserProfiles::EligibilityListDownloadParams} for more
          # details.
          #
          # @overload download(eligibility_list_id, betas: nil, workspace_id: nil, request_options: {})
          #
          # @param eligibility_list_id [String] The ID of the version whose file to download (`elst_...`).
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send
          #
          # @param workspace_id [String] Optional header to select the Workspace for this request. The value is a Workspa
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::Beta::UserProfiles::BetaEligibilityListFileRetiredError]
          # @raise [Anthropic::Models::Beta::UserProfiles::BetaEligibilityListNotFoundError]
          # @raise [Anthropic::Models::Beta::BetaAuthorizationCheckUnavailableError]
          #
          # @return [StringIO]
          #
          # @see Anthropic::Models::Beta::UserProfiles::EligibilityListDownloadParams
          def download(eligibility_list_id, params = {})
            parsed, options =
              Anthropic::Beta::UserProfiles::EligibilityListDownloadParams.dump_request(
                params,
                :eligibility_list_id
              )
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::USER_PROFILES_ELIGIBILITY_LISTS_DOWNLOAD,
              span_attributes: {"anthropic.user_profile.eligibility_list.id" => eligibility_list_id},
              span_route: "/v1/user_profiles/eligibility_lists/{eligibility_list_id}/content",
              method: :get,
              path: ["v1/user_profiles/eligibility_lists/%1$s/content", eligibility_list_id],
              headers: {"accept" => "application/binary", **parsed}.transform_keys(
                betas: "anthropic-beta",
                workspace_id: "anthropic-workspace-id"
              ),
              model: StringIO,
              options: {extra_headers: {"anthropic-beta" => "platform-efs-attestation-2026-11-05"}, **options}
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
