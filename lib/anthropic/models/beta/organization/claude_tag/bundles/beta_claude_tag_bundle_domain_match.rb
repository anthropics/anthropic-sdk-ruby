# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleDomainMatch < Anthropic::Internal::Type::BaseModel
              # @!attribute condition
              #   A CEL expression that the requests also fit. Null when there is none. This API
              #   cannot set it.
              #
              #   @return [String, nil]
              required :condition, String, nil?: true

              # @!attribute hosts
              #   The hosts. An entry is a hostname, or `*.` followed by a domain, which covers
              #   the hosts under that domain and not the domain itself. `["*"]` covers every
              #   host. Never empty.
              #
              #   @return [Array<String>]
              required :hosts, Anthropic::Internal::Type::ArrayOf[String]

              # @!attribute http_methods
              #   The HTTP methods. Null for every method.
              #
              #   @return [Array<Symbol, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod>, nil]
              required :http_methods,
                       -> {
                         Anthropic::Internal::Type::ArrayOf[
                           enum: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod
                         ]
                       },
                       api_name: :methods,
                       nil?: true

              # @!attribute path_patterns
              #   RE2 regular expressions for the paths. Null for every path.
              #
              #   @return [Array<String>, nil]
              required :path_patterns, Anthropic::Internal::Type::ArrayOf[String], nil?: true

              # @!attribute ports
              #   The ports. Null for every port.
              #
              #   @return [Array<Integer>, nil]
              required :ports, Anthropic::Internal::Type::ArrayOf[Integer], nil?: true

              # @!method initialize(condition:, hosts:, http_methods:, path_patterns:, ports:)
              #   The requests that a Bundle Domain covers: those that fit every field.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch}
              #   for more details.
              #
              #   @param condition [String, nil] A CEL expression that the requests also fit. Null when there is none.
              #
              #   @param hosts [Array<String>] The hosts.
              #
              #   @param http_methods [Array<Symbol, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod>, nil] The HTTP methods. Null for every method.
              #
              #   @param path_patterns [Array<String>, nil] RE2 regular expressions for the paths. Null for every path.
              #
              #   @param ports [Array<Integer>, nil] The ports. Null for every port.
            end
          end
        end
      end
    end
  end
end
