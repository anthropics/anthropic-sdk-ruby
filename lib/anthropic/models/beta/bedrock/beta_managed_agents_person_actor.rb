# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsPersonActor < Anthropic::Internal::Type::BaseModel
          # @!attribute issuer
          #   The person's identity provider.
          #
          #   @return [String]
          required :issuer, String

          # @!attribute subject
          #   The person's subject at that identity provider.
          #
          #   @return [String]
          required :subject, String

          # @!attribute type
          #
          #   @return [Symbol, :person_actor]
          required :type, const: :person_actor

          # @!method initialize(issuer:, subject:, type: :person_actor)
          #   A person who signed in through an identity provider.
          #
          #   @param issuer [String] The person's identity provider.
          #
          #   @param subject [String] The person's subject at that identity provider.
          #
          #   @param type [Symbol, :person_actor]
        end
      end
    end
  end
end
