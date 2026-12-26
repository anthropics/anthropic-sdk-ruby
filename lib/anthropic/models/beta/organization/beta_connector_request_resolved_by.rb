# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaConnectorRequestResolvedBy
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # A member of the organization, by identity only: their user ID, name and
          # email address.
          variant :user_actor, -> { Anthropic::Beta::Organization::BetaConnectorUserActor }

          # The Admin API key that acted, identified by its ID.
          variant :api_actor, -> { Anthropic::Beta::Organization::BetaConnectorAPIActor }

          module Type
            extend Anthropic::Internal::Type::Enum

            USER_ACTOR = :user_actor
            API_ACTOR = :api_actor

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Organization::BetaConnectorRequestResolvedBy::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String, nil] :email_address The member's email address; null if the account was deleted.
          #
          #   @option args [String, nil] :name The member's full name; null if not set or the account was deleted.
          #
          #   @option args [String] :user_id Tagged ID of the user (`user_` prefix).
          #
          #   @option args [String] :api_key_id Tagged ID of the API key (`apikey_` prefix).
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Organization::BetaConnectorUserActor, Anthropic::Models::Beta::Organization::BetaConnectorAPIActor]
          def self.new(type:, **args)
            case type.to_sym
            when :user_actor
              Anthropic::Beta::Organization::BetaConnectorUserActor.new(**args)
            when :api_actor
              Anthropic::Beta::Organization::BetaConnectorAPIActor.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
