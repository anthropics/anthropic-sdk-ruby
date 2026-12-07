# typed: strong

module Anthropic
  module Models
    module Beta
      module UserProfiles
        class BetaEligibilityListFileRetiredErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::UserProfiles::BetaEligibilityListFileRetiredErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # The version's file has been retired. List the versions again and download the
          # newest.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :eligibility_list_file_retired)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
