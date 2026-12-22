# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDomainLimitExceededErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaDomainLimitExceededErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The Bundle holds as many Bundle Domains as it can. Only a create returns this.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :domain_limit_exceeded)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
