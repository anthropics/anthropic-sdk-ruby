# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaDomainAlreadyExistsErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaDomainAlreadyExistsErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          # That Bundle Domain's identifier, starting with `apr_`.
          sig { returns(String) }
          attr_accessor :domain_id

          sig { returns(Symbol) }
          attr_accessor :error_code

          # Another Bundle Domain of the Bundle has the same `match` and `action`.
          sig do
            params(domain_id: String, error_code: Symbol).returns(
              T.attached_class
            )
          end
          def self.new(
            # That Bundle Domain's identifier, starting with `apr_`.
            domain_id:,
            error_code: :domain_already_exists
          )
          end

          sig { override.returns({ domain_id: String, error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
