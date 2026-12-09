# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        # @see Anthropic::Resources::Beta::Organization::IPAllowlist#update
        class IPAllowlistUpdateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          # @!attribute ip_ranges
          #   Every range the list should hold, each an IPv4 or IPv6 range in CIDR notation or
          #   a single address. The response returns each range in a normalized form, so
          #   `10.0.0.5/24` becomes `10.0.0.0/24`.
          #
          #   @return [Array<String>]
          required :ip_ranges, Anthropic::Internal::Type::ArrayOf[String]

          # @!attribute ip_ranges_version
          #   The `ip_ranges_version` from the read or replace this change is based on.
          #
          #   @return [String]
          required :ip_ranges_version, String

          # @!attribute betas
          #   This endpoint is in beta: requests must send `admin-ip-allowlist-2026-10-22` in
          #   this header.
          #
          #   @return [Array<Symbol, String, Anthropic::Models::AnthropicBeta>, nil]
          optional :betas, -> { Anthropic::Internal::Type::ArrayOf[union: Anthropic::AnthropicBeta] }

          # @!method initialize(ip_ranges:, ip_ranges_version:, betas: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Anthropic::Models::Beta::Organization::IPAllowlistUpdateParams} for more
          #   details.
          #
          #   @param ip_ranges [Array<String>] Every range the list should hold, each an IPv4 or IPv6 range in CIDR notation or
          #
          #   @param ip_ranges_version [String] The `ip_ranges_version` from the read or replace this change is based on.
          #
          #   @param betas [Array<Symbol, String, Anthropic::Models::AnthropicBeta>] This endpoint is in beta: requests must send `admin-ip-allowlist-2026-10-22` in
          #
          #   @param request_options [Anthropic::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
