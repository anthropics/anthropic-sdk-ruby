# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleDomainMatchParam < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchParam,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The hosts. An entry is a hostname, or `*.` followed by a domain. `*.example.com`
              # does not cover `example.com` itself. To allow every host, send `["*"]`. You
              # cannot use `*` in a block or with other hosts.
              sig { returns(T::Array[String]) }
              attr_accessor :hosts

              # The HTTP methods. Null covers every method, including `POST` and `DELETE`.
              # Defaults to `GET`, `HEAD`, and `OPTIONS` for an allow and to every method for a
              # block.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::OrSymbol
                    ]
                  )
                )
              end
              attr_accessor :http_methods

              # RE2 regular expressions for the paths. A pattern can match anywhere in the path.
              # Null, the default, covers every path.
              sig { returns(T.nilable(T::Array[String])) }
              attr_accessor :path_patterns

              # The port numbers. Defaults to `[443]` for an allow, and to null, which covers
              # every port, for a block. It cannot be null for an allow.
              sig { returns(T.nilable(T::Array[Integer])) }
              attr_accessor :ports

              # The requests to cover.
              sig do
                params(
                  hosts: T::Array[String],
                  http_methods:
                    T.nilable(
                      T::Array[
                        Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::OrSymbol
                      ]
                    ),
                  path_patterns: T.nilable(T::Array[String]),
                  ports: T.nilable(T::Array[Integer])
                ).returns(T.attached_class)
              end
              def self.new(
                # The hosts. An entry is a hostname, or `*.` followed by a domain. `*.example.com`
                # does not cover `example.com` itself. To allow every host, send `["*"]`. You
                # cannot use `*` in a block or with other hosts.
                hosts:,
                # The HTTP methods. Null covers every method, including `POST` and `DELETE`.
                # Defaults to `GET`, `HEAD`, and `OPTIONS` for an allow and to every method for a
                # block.
                http_methods: nil,
                # RE2 regular expressions for the paths. A pattern can match anywhere in the path.
                # Null, the default, covers every path.
                path_patterns: nil,
                # The port numbers. Defaults to `[443]` for an allow, and to null, which covers
                # every port, for a block. It cannot be null for an allow.
                ports: nil
              )
              end

              sig do
                override.returns(
                  {
                    hosts: T::Array[String],
                    http_methods:
                      T.nilable(
                        T::Array[
                          Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::OrSymbol
                        ]
                      ),
                    path_patterns: T.nilable(T::Array[String]),
                    ports: T.nilable(T::Array[Integer])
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
  end
end
