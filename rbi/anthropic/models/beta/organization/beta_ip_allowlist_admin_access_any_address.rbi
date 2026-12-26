# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaIPAllowlistAdminAccessAnyAddress < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaIPAllowlistAdminAccessAnyAddress,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :type

          # People who manage the list may open its settings page from any address.
          sig { params(type: Symbol).returns(T.attached_class) }
          def self.new(type: :any_address)
          end

          sig { override.returns({ type: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
