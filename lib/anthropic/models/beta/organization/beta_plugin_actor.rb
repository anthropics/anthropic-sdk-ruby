# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaPluginActor
          extend Anthropic::Internal::Type::Union

          discriminator :type

          variant :user_actor, -> { Anthropic::Beta::Organization::BetaPluginUserActor }

          variant :api_actor, -> { Anthropic::Beta::Organization::BetaPluginAPIActor }

          module Type
            extend Anthropic::Internal::Type::Enum

            USER_ACTOR = :user_actor
            API_ACTOR = :api_actor

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Organization::BetaPluginUserActor, Anthropic::Models::Beta::Organization::BetaPluginAPIActor)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Organization::BetaPluginActor} for more details.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Organization::BetaPluginActor::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String, nil] :email_address The member's email address; may be null, for example when they are no longer a…
          #
          #   @option args [String] :user_id The member's User ID.
          #
          #   @option args [String] :api_key_id The key's ID.
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Organization::BetaPluginUserActor, Anthropic::Models::Beta::Organization::BetaPluginAPIActor]
          def self.new(type:, **args)
            case type.to_sym
            when :user_actor
              Anthropic::Beta::Organization::BetaPluginUserActor.new(**args)
            when :api_actor
              Anthropic::Beta::Organization::BetaPluginAPIActor.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
