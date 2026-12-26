# typed: strong

module Anthropic
  module Models
    module Beta
      module UserProfiles
        class BetaEligibilityListNotFoundErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::UserProfiles::BetaEligibilityListNotFoundErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # No version of an eligibility list that the organization can read has this ID.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :eligibility_list_not_found)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
