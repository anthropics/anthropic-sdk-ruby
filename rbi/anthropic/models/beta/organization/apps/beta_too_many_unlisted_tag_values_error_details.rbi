# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaTooManyUnlistedTagValuesErrorDetails < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Apps::BetaTooManyUnlistedTagValuesErrorDetails,
                  Anthropic::Internal::AnyHash
                )
              end

            sig { returns(Symbol) }
            attr_accessor :error_code

            # The tag key accepts any value and has reached its limit of different values that
            # are not on its list. Use a value it has had before, use another tag key, or have
            # an owner switch it to a list in claude.ai's settings and add the value to the
            # list.
            sig { params(error_code: Symbol).returns(T.attached_class) }
            def self.new(error_code: :too_many_unlisted_tag_values)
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
