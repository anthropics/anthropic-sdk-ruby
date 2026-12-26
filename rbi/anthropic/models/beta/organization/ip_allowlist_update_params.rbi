# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class IPAllowlistUpdateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::IPAllowlistUpdateParams,
                Anthropic::Internal::AnyHash
              )
            end

          # Every range the list should hold, each an IPv4 or IPv6 range in CIDR notation or
          # a single address. The response returns each range in a normalized form, so
          # `10.0.0.5/24` becomes `10.0.0.0/24`.
          sig { returns(T::Array[String]) }
          attr_accessor :ip_ranges

          # The `ip_ranges_version` from the read or replace this change is based on.
          sig { returns(String) }
          attr_accessor :ip_ranges_version

          # This endpoint is in beta: requests must send `admin-ip-allowlist-2026-10-22` in
          # this header.
          sig do
            returns(
              T.nilable(
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              )
            )
          end
          attr_reader :betas

          sig do
            params(
              betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
            ).void
          end
          attr_writer :betas

          sig do
            params(
              ip_ranges: T::Array[String],
              ip_ranges_version: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Every range the list should hold, each an IPv4 or IPv6 range in CIDR notation or
            # a single address. The response returns each range in a normalized form, so
            # `10.0.0.5/24` becomes `10.0.0.0/24`.
            ip_ranges:,
            # The `ip_ranges_version` from the read or replace this change is based on.
            ip_ranges_version:,
            # This endpoint is in beta: requests must send `admin-ip-allowlist-2026-10-22` in
            # this header.
            betas: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                ip_ranges: T::Array[String],
                ip_ranges_version: String,
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
                request_options: Anthropic::RequestOptions
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
