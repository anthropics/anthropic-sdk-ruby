# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleDomainMatchUpdate < Anthropic::Internal::Type::BaseModel
              # @!attribute hosts
              #   The hosts, as the whole list. An entry is a hostname, or `*.` followed by a
              #   domain. `*.example.com` does not cover `example.com` itself. To allow every
              #   host, send `["*"]`. You cannot use `*` in a block or with other hosts.
              #
              #   @return [Array<String>, nil]
              optional :hosts, Anthropic::Internal::Type::ArrayOf[String]

              # @!attribute http_methods
              #   The HTTP methods, as the whole list. Null covers every method, including `POST`
              #   and `DELETE`.
              #
              #   @return [Array<Symbol, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod>, nil]
              optional :http_methods,
                       -> {
                         Anthropic::Internal::Type::ArrayOf[
                           enum: Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod
                         ]
                       },
                       api_name: :methods,
                       nil?: true

              # @!attribute path_patterns
              #   RE2 regular expressions for the paths, as the whole list. A pattern can match
              #   anywhere in the path. Null covers every path.
              #
              #   @return [Array<String>, nil]
              optional :path_patterns, Anthropic::Internal::Type::ArrayOf[String], nil?: true

              # @!attribute ports
              #   The port numbers, as the whole list. Null covers every port. It cannot be null
              #   for an allow.
              #
              #   @return [Array<Integer>, nil]
              optional :ports, Anthropic::Internal::Type::ArrayOf[Integer], nil?: true

              # @!method initialize(hosts: nil, http_methods: nil, path_patterns: nil, ports: nil)
              #   The requests to cover. A field left out is unchanged.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchUpdate}
              #   for more details.
              #
              #   @param hosts [Array<String>] The hosts, as the whole list.
              #
              #   @param http_methods [Array<Symbol, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod>, nil] The HTTP methods, as the whole list.
              #
              #   @param path_patterns [Array<String>, nil] RE2 regular expressions for the paths, as the whole list.
              #
              #   @param ports [Array<Integer>, nil] The port numbers, as the whole list. Null covers every port.
            end
          end
        end
      end
    end
  end
end
