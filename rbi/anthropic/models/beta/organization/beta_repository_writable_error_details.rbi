# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaRepositoryWritableErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaRepositoryWritableErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # Each such entry as sent, in the order sent.
          sig { returns(T::Array[String]) }
          attr_accessor :repositories

          # An added entry of `read_only_repositories` names a repository that the Bundle
          # grants write access to, and the request leaves `repositories` out.
          sig do
            params(repositories: T::Array[String], error_code: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # Each such entry as sent, in the order sent.
            repositories:,
            error_code: :repository_writable
          )
          end

          sig do
            override.returns(
              { error_code: Symbol, repositories: T::Array[String] }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
