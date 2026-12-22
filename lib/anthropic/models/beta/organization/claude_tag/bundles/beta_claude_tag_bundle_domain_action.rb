# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module ClaudeTag
          module Bundles
            # What happens to the requests. More types can be added.
            module BetaClaudeTagBundleDomainAction
              extend Anthropic::Internal::Type::Union

              discriminator :type

              # Let the requests through.
              variant :allow,
                      -> { Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow }

              # Refuse the requests.
              variant :block,
                      -> { Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock }

              module Type
                extend Anthropic::Internal::Type::Enum

                ALLOW = :allow
                BLOCK = :block

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @!method self.variants
              #   @return [Array(Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock)]

              # Creates a new instance of the variant class whose `type` matches the given
              # value, passing the remaining arguments to its constructor.
              #
              # @param type [Symbol, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAction::Type, String]
              #
              # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
              #
              # @raise [ArgumentError]
              # @return [Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow, Anthropic::Models::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock]
              def self.new(type:, **args)
                case type.to_sym
                when :allow
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainAllow.new(
                    **args
                  )
                when :block
                  Anthropic::Beta::Organization::ClaudeTag::Bundles::BetaClaudeTagBundleDomainBlock.new(
                    **args
                  )
                else
                  raise ArgumentError, "unknown type: #{type}"
                end
              end
            end
          end
        end
      end
    end
  end
end
