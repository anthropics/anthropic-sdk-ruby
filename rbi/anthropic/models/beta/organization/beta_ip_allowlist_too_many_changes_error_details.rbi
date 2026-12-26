# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistTooManyChangesErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistTooManyChangesErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          # The number of ranges the request adds.
          sig { returns(Integer) }
          attr_accessor :added

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The most changes one request can make.
          sig { returns(Integer) }
          attr_accessor :max_changes

          # The number of ranges the request removes.
          sig { returns(Integer) }
          attr_accessor :removed

          # The request adds and removes more ranges than one request can. Make the change
          # over several requests.
          sig do
            params(
              added: Integer,
              max_changes: Integer,
              removed: Integer,
              error_code: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The number of ranges the request adds.
            added:,
            # The most changes one request can make.
            max_changes:,
            # The number of ranges the request removes.
            removed:,
            error_code: :ip_allowlist_too_many_changes
          )
          end

          sig do
            override.returns(
              {
                added: Integer,
                error_code: Symbol,
                max_changes: Integer,
                removed: Integer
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
