# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module Apps
          class BetaTagValueArchivedErrorDetails < Anthropic::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Organization::Apps::BetaTagValueArchivedErrorDetails,
                  Anthropic::Internal::AnyHash
                )
              end

            sig { returns(Symbol) }
            attr_accessor :error_code

            # The tag key accepts any value except the archived values on its list, and this
            # is one of them, so only a project that already has it can keep it. Use another
            # value.
            sig { params(error_code: Symbol).returns(T.attached_class) }
            def self.new(error_code: :tag_value_archived)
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
