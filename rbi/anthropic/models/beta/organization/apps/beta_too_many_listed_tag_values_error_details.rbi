# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaTooManyListedTagValuesErrorDetails < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Apps::BetaTooManyListedTagValuesErrorDetails,
                  Anthropic::Internal::AnyHash
                )
              end

            sig { returns(Symbol) }
            attr_accessor :error_code

            # The tag key already has the maximum number of active values on its list. Archive
            # values in claude.ai's settings first.
            sig { params(error_code: Symbol).returns(T.attached_class) }
            def self.new(error_code: :too_many_listed_tag_values)
            end

            sig { override.returns({ error_code: Symbol }) }
            def to_hash
            end
          end
        end
      end
    end
  end
end
