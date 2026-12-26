# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaClaudeTagCredentialsNotEnabledErrorDetails < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaClaudeTagCredentialsNotEnabledErrorDetails,
                Anthropic::Internal::AnyHash
              )
            end

          sig { returns(Symbol) }
          attr_accessor :error_code

          # Bundle Credentials are not enabled for the organization. An organization owner
          # can delete the credential in claude.ai.
          sig { params(error_code: Symbol).returns(T.attached_class) }
          def self.new(error_code: :claude_tag_credentials_not_enabled)
          end

          sig { override.returns({ error_code: Symbol }) }
          def to_hash
          end
        end
      end
    end
  end
end
