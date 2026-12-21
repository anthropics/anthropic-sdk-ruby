# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleCredentialBasicAuthParam < Anthropic::Internal::Type::BaseModel
              # @!attribute password
              #   The password, up to 8,192 bytes. It can be empty. Never returned.
              #
              #   @return [String]
              required :password, String, sensitive: true

              # @!attribute type
              #
              #   @return [Symbol, :basic]
              required :type, const: :basic

              # @!attribute username
              #   The username, 1 to 512 bytes. Never returned.
              #
              #   @return [String]
              required :username, String, sensitive: true

              # @!method initialize(password:, username:, type: :basic)
              #   Send a username and password by HTTP Basic authentication.
              #
              #   @param password [String] The password, up to 8,192 bytes. It can be empty. Never returned.
              #
              #   @param username [String] The username, 1 to 512 bytes. Never returned.
              #
              #   @param type [Symbol, :basic]
            end
          end
        end
      end
    end
  end
end
