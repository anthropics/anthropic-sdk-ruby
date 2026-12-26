# frozen_string_literal: true

require "pathname"
require "uri"

module Anthropic
  module Config
    class << self
      def config_file_path(profile)
        validate_profile_name!(profile)
        Anthropic::Credentials.config_file_path(profile)
      end

      def credentials_file_path(profile)
        validate_profile_name!(profile)
        Anthropic::Credentials.config_dir.join("credentials", "#{profile}.json")
      end

      def active_profile
        profile = Anthropic::Credentials.active_profile
        validate_profile_name!(profile)
        profile
      end

      def active_profile_config?
        Anthropic::Credentials.active_profile_config?
      end

      def validate_profile_name!(profile, source: "profile name")
        Anthropic::Internal::SecureFS::TrustedPath.trust("/").child(profile.to_s)
        nil
      rescue Anthropic::Internal::SecureFS::Error => e
        raise Anthropic::Errors::ConfigurationError, "#{source} is invalid: #{e.message}"
      end

      def require_https!(url, field:)
        may_hold_password = url.to_s.include?("@")
        got = may_hold_password ? "the URL is left out because it may hold a password" : "got '#{url}'"

        begin
          uri = URI.parse(url.to_s)
        rescue URI::InvalidURIError => e
          # The parse error quotes the URL too.
          raise Anthropic::Errors::ConfigurationError,
                "#{field} is not a valid URL (#{got})",
                cause: may_hold_password ? nil : e
        end

        return if uri.scheme == "https"
        return if uri.scheme == "http" && %w[localhost 127.0.0.1 ::1].include?(uri.hostname)

        raise Anthropic::Errors::ConfigurationError,
              "#{field} must use https (#{got}); the token-exchange endpoint " \
              "carries secret material and cannot be used over cleartext HTTP."
      end
    end
  end
end
