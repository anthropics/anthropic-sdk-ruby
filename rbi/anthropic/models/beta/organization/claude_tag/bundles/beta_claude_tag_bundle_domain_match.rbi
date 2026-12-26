# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleDomainMatch < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMatch,
                    Anthropic::Internal::AnyHash
                  )
                end

              # A CEL expression that the requests also fit. Null when there is none. This API
              # cannot set it.
              sig { returns(T.nilable(String)) }
              attr_accessor :condition

              # The hosts. An entry is a hostname, or `*.` followed by a domain, which covers
              # the hosts under that domain and not the domain itself. `["*"]` covers every
              # host. Never empty.
              sig { returns(T::Array[String]) }
              attr_accessor :hosts

              # The HTTP methods. Null for every method.
              sig do
                returns(
                  T.nilable(
                    T::Array[
                      Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::TaggedSymbol
                    ]
                  )
                )
              end
              attr_accessor :http_methods

              # RE2 regular expressions for the paths. Null for every path.
              sig { returns(T.nilable(T::Array[String])) }
              attr_accessor :path_patterns

              # The ports. Null for every port.
              sig { returns(T.nilable(T::Array[Integer])) }
              attr_accessor :ports

              # The requests that a Bundle Domain covers: those that fit every field.
              sig do
                params(
                  condition: T.nilable(String),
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
                # A CEL expression that the requests also fit. Null when there is none. This API
                # cannot set it.
                condition:,
                # The hosts. An entry is a hostname, or `*.` followed by a domain, which covers
                # the hosts under that domain and not the domain itself. `["*"]` covers every
                # host. Never empty.
                hosts:,
                # The HTTP methods. Null for every method.
                http_methods:,
                # RE2 regular expressions for the paths. Null for every path.
                path_patterns:,
                # The ports. Null for every port.
                ports:
              )
              end

              sig do
                override.returns(
                  {
                    condition: T.nilable(String),
                    hosts: T::Array[String],
                    http_methods:
                      T.nilable(
                        T::Array[
                          Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainMethod::TaggedSymbol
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
