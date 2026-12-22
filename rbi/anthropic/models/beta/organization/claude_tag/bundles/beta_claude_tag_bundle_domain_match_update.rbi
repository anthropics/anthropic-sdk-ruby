# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleDomainMatchUpdate < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatchUpdate,
                    Anthropic::Internal::AnyHash
                  )
                end

              # The hosts, as the whole list. An entry is a hostname, or `*.` followed by a
              # domain. `*.example.com` does not cover `example.com` itself. To allow every
              # host, send `["*"]`. You cannot use `*` in a block or with other hosts.
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :hosts

              sig { params(hosts: T::Array[String]).void }
              attr_writer :hosts

              # The HTTP methods, as the whole list. Null covers every method, including `POST`
              # and `DELETE`.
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

              # RE2 regular expressions for the paths, as the whole list. A pattern can match
              # anywhere in the path. Null covers every path.
              sig { returns(T.nilable(T::Array[String])) }
              attr_accessor :path_patterns

              # The port numbers, as the whole list. Null covers every port. It cannot be null
              # for an allow.
              sig { returns(T.nilable(T::Array[Integer])) }
              attr_accessor :ports

              # The requests to cover. A field left out is unchanged.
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
                # The hosts, as the whole list. An entry is a hostname, or `*.` followed by a
                # domain. `*.example.com` does not cover `example.com` itself. To allow every
                # host, send `["*"]`. You cannot use `*` in a block or with other hosts.
                hosts: nil,
                # The HTTP methods, as the whole list. Null covers every method, including `POST`
                # and `DELETE`.
                http_methods: nil,
                # RE2 regular expressions for the paths, as the whole list. A pattern can match
                # anywhere in the path. Null covers every path.
                path_patterns: nil,
                # The port numbers, as the whole list. Null covers every port. It cannot be null
                # for an allow.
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
