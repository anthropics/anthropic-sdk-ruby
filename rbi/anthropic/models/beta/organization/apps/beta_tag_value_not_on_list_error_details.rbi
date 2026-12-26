# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaTagValueNotOnListErrorDetails < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Apps::BetaTagValueNotOnListErrorDetails,
                  Anthropic::Internal::AnyHash
                )
              end

            sig { returns(Symbol) }
            attr_accessor :error_code

            # The tag key accepts only its active listed values, or the value the project
            # already has. Add the value to the list first; an archived value must be made
            # active again in claude.ai's settings.
            sig { params(error_code: Symbol).returns(T.attached_class) }
            def self.new(error_code: :tag_value_not_on_list)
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
