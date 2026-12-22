# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleDomainMatchParam < Anthropic::Internal::Type::BaseModel
              # @!attribute hosts
              #   The hosts. An entry is a hostname, or `*.` followed by a domain. `*.example.com`
              #   does not cover `example.com` itself. To allow every host, send `["*"]`. You
              #   cannot use `*` in a block or with other hosts.
              #
              #   @return [Array<String>]
              required :hosts, Anthropic::Internal::Type::ArrayOf[String]

              # @!attribute http_methods
              #   The HTTP methods. Null covers every method, including `POST` and `DELETE`.
              #   Defaults to `GET`, `HEAD`, and `OPTIONS` for an allow and to every method for a
              #   block.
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
              #   RE2 regular expressions for the paths. A pattern can match anywhere in the path.
              #   Null, the default, covers every path.
              #
              #   @return [Array<String>, nil]
              optional :path_patterns, Anthropic::Internal::Type::ArrayOf[String], nil?: true

              # @!attribute ports
              #   The port numbers. Defaults to `[443]` for an allow, and to null, which covers
              #   every port, for a block. It cannot be null for an allow.
              #
              #   @return [Array<Integer>, nil]
              optional :ports, Anthropic::Internal::Type::ArrayOf[Integer], nil?: true

              # @!method initialize(hosts:, http_methods: nil, path_patterns: nil, ports: nil)
              #   The requests to cover.
              #
              #   Some parameter documentations has been truncated, see
              #   {Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchParam}
              #   for more details.
              #
              #   @param hosts [Array<String>] The hosts. An entry is a hostname, or `*.` followed by a domain.
              #
              #   @param http_methods [Array<Symbol, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod>, nil] The HTTP methods. Null covers every method, including `POST` and `DELETE`.
              #
              #   @param path_patterns [Array<String>, nil] RE2 regular expressions for the paths. A pattern can match anywhere in the path.
              #
              #   @param ports [Array<Integer>, nil] The port numbers.
            end
          end
        end
      end
    end
  end
end
