# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaRepositoryRenamedErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaRepositoryRenamedErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          # Each such entry as sent, mapped to the repository's current entry.
          sig { returns(T::Hash[Symbol, String]) }
          attr_accessor :current_names

          sig { returns(Symbol) }
          attr_accessor :error_code

          # An added entry is a former name of a repository that is available to the
          # organization.
          sig do
            params(
              current_names: T::Hash[Symbol, String],
              error_code: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Each such entry as sent, mapped to the repository's current entry.
            current_names:,
            error_code: :repository_renamed
          )
          end

          sig do
            override.returns(
              { current_names: T::Hash[Symbol, String], error_code: Symbol }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
