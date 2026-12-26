# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            class BetaClaudeTagBundleDomainAllow < Anthropic::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow,
                    Anthropic::Internal::AnyHash
                  )
                end

              sig { returns(Symbol) }
              attr_accessor :type

              # Let the requests through.
              sig { params(type: Symbol).returns(T.attached_class) }
              def self.new(type: :allow)
              end

              sig { override.returns({ type: Symbol }) }
              def to_hash
              end
            end
          end
        end
      end
    end
  end
end
