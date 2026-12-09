# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class IPAllowlist
          # Retrieve the organization's IP allowlist and whether it is enforced.
          #
          # **Accepted credentials:** in a Claude Enterprise organization, an
          # organization-level Admin API key with the `read:ip_allowlist`,
          # `write:ip_allowlist` or `read:org_audit` scope. In a Claude Console
          # organization, an Admin API key, an OAuth access token with the `org:admin`
          # scope, or a personal key or service account key that isn't scoped to a workspace
          # and whose linked account has the admin role.
          #
          # While the list is enforced and holds a range, a request from an address outside
          # it returns `403`.
          #
          # Every request must include the beta header
          # `anthropic-beta: admin-ip-allowlist-2026-10-22`. A request without it, or from
          # an organization not enabled for this beta, returns `404`. The IP Allowlist API
          # is in beta and is available to Claude Enterprise and Claude Console
          # organizations. It is not available to organizations managed through a cloud
          # provider.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Organization::IPAllowlistRetrieveParams} for more
          # details.
          #
          # @overload retrieve(betas: nil, request_options: {})
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `admin-ip-allowlist-2026-10-22` in
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::OrganizationTypeNotSupportedError]
          # @raise [Anthropic::Models::BetaIPNotInAllowedRangeError]
          # @raise [Anthropic::Models::SandboxEgressRestrictedError]
          #
          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlist]
          #
          # @see Anthropic::Models::Beta::Organization::IPAllowlistRetrieveParams
          def retrieve(params = {})
            parsed, options = Anthropic::Beta::Organization::IPAllowlistRetrieveParams.dump_request(params)
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_IP_ALLOWLIST_RETRIEVE,
              span_route: "/v1/organizations/ip_allowlist",
              method: :get,
              path: "v1/organizations/ip_allowlist",
              headers: parsed.transform_keys(betas: "anthropic-beta"),
              model: Anthropic::Beta::Organization::BetaIPAllowlist,
              options: {extra_headers: {"anthropic-beta" => "admin-ip-allowlist-2026-10-22"}, **options}
            )
          end

          # Replace the organization's IP allowlist with a new list, in one atomic write.
          # Ranges the request leaves out are removed. This does not turn enforcement on or
          # off.
          #
          # Send the `ip_ranges_version` from the read the change is based on. If the list
          # has changed since then and the request would change it, the request returns
          # `409` with the error code `ip_allowlist_version_mismatch`: read the list again,
          # reapply your change to it, and send the new version.
          #
          # While the list is enforced, it cannot be empty and must include the address the
          # request comes from. Only that address is checked, so a replace can shut out your
          # other systems. A change normally applies within about 15 minutes and can take
          # longer. Until then, a removed range can still be accepted and an added one
          # refused, so wait before you move traffic to a new range.
          #
          # A request cannot grow the list past 1,000 ranges, and a new range can be no
          # broader than `/8` in IPv4 or `/32` in IPv6. One request can add and remove up to
          # 450 ranges in total, so make a larger change over several requests.
          #
          # An SDK can retry a request by itself, so an error can follow an attempt that
          # applied. Wait a few seconds and read the list before you retry.
          #
          # **Accepted credentials:** in a Claude Enterprise organization, an
          # organization-level Admin API key with the `write:ip_allowlist` scope. In a
          # Claude Console organization, an Admin API key, an OAuth access token with the
          # `org:admin` scope, or a personal key or service account key that isn't scoped to
          # a workspace and whose linked account has the admin role.
          #
          # While the list is enforced and holds a range, a request from an address outside
          # it returns `403`.
          #
          # Every request must include the beta header
          # `anthropic-beta: admin-ip-allowlist-2026-10-22`. A request without it, or from
          # an organization not enabled for this beta, returns `404`. The IP Allowlist API
          # is in beta and is available to Claude Enterprise and Claude Console
          # organizations. It is not available to organizations managed through a cloud
          # provider.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Organization::IPAllowlistUpdateParams} for more
          # details.
          #
          # @overload update(ip_ranges:, ip_ranges_version:, betas: nil, request_options: {})
          #
          # @param ip_ranges [Array<String>] Body param: Every range the list should hold, each an IPv4 or IPv6 range in CIDR
          #
          # @param ip_ranges_version [String] Body param: The `ip_ranges_version` from the read or replace this change is base
          #
          # @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] Header param: This endpoint is in beta: requests must send
          #
          # @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @raise [Anthropic::Models::Beta::Organization::BetaIPAllowlistCannotRemoveLastRangeError]
          # @raise [Anthropic::Models::Beta::Organization::BetaIPAllowlistDuplicateRangeError]
          # @raise [Anthropic::Models::Beta::Organization::BetaIPAllowlistRangeTooBroadError]
          # @raise [Anthropic::Models::Beta::Organization::BetaIPAllowlistTooManyChangesError]
          # @raise [Anthropic::Models::Beta::Organization::BetaIPAllowlistTooManyRangesError]
          # @raise [Anthropic::Models::Beta::Organization::BetaIPAllowlistWouldLockOutError]
          # @raise [Anthropic::Models::OrganizationTypeNotSupportedError]
          # @raise [Anthropic::Models::Beta::Organization::BetaIPAllowlistChangesDisabledError]
          # @raise [Anthropic::Models::BetaIPNotInAllowedRangeError]
          # @raise [Anthropic::Models::SandboxEgressRestrictedError]
          # @raise [Anthropic::Models::Beta::Organization::BetaIPAllowlistBusyError]
          # @raise [Anthropic::Models::Beta::Organization::BetaIPAllowlistVersionMismatchError]
          #
          # @return [Anthropic::Models::Beta::Organization::BetaIPAllowlist]
          #
          # @see Anthropic::Models::Beta::Organization::IPAllowlistUpdateParams
          def update(params)
            parsed, options = Anthropic::Beta::Organization::IPAllowlistUpdateParams.dump_request(params)
            header_params = {betas: "anthropic-beta"}
            @client.request(
              qualifiers: {beta: "true"},
              span_name: Anthropic::Internal::Tracing::SpanName::ORGANIZATION_IP_ALLOWLIST_UPDATE,
              span_route: "/v1/organizations/ip_allowlist",
              method: :post,
              path: "v1/organizations/ip_allowlist",
              headers: parsed.slice(*header_params.keys).transform_keys(header_params),
              body: parsed.except(*header_params.keys),
              model: Anthropic::Beta::Organization::BetaIPAllowlist,
              options: {extra_headers: {"anthropic-beta" => "admin-ip-allowlist-2026-10-22"}, **options}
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
