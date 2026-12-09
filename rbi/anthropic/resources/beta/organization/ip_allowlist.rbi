# typed: strong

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
          sig do
            params(
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Organization::BetaIPAllowlist)
          end
          def retrieve(
            # This endpoint is in beta: requests must send `admin-ip-allowlist-2026-10-22` in
            # this header.
            betas: nil,
            request_options: {}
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
          sig do
            params(
              ip_ranges: T::Array[String],
              ip_ranges_version: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Organization::BetaIPAllowlist)
          end
          def update(
            # Body param: Every range the list should hold, each an IPv4 or IPv6 range in CIDR
            # notation or a single address. The response returns each range in a normalized
            # form, so `10.0.0.5/24` becomes `10.0.0.0/24`.
            ip_ranges:,
            # Body param: The `ip_ranges_version` from the read or replace this change is
            # based on.
            ip_ranges_version:,
            # Header param: This endpoint is in beta: requests must send
            # `admin-ip-allowlist-2026-10-22` in this header.
            betas: nil,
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
