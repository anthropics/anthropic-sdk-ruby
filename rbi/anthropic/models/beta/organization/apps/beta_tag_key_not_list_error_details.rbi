# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaTagKeyNotListErrorDetails < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Apps::BetaTagKeyNotListErrorDetails,
                  Anthropic::Internal::AnyHash
                )
              end

            sig { returns(Symbol) }
            attr_accessor :error_code

            # The tag key accepts any value, so this API does not list its values or add
            # values to it. An owner can switch it to a list in claude.ai's settings.
            sig { params(error_code: Symbol).returns(T.attached_class) }
            def self.new(error_code: :tag_key_not_list)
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
