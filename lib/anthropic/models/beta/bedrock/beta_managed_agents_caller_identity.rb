# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # The caller that made a request: a person, an IAM role, an IAM user or an AWS
        # account's root user. Treat a `type` you don't know as an unknown caller.
        module BetaManagedAgentsCallerIdentity
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # A person who signed in through an identity provider.
          variant :person_actor, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor }

          # An IAM role.
          variant :role_actor, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor }

          # An IAM user.
          variant :iam_user_actor, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor }

          # The root user of an AWS account.
          variant :root_user_actor, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor }

          module Type
            extend Anthropic::Internal::Type::Enum

            PERSON_ACTOR = :person_actor
            ROLE_ACTOR = :role_actor
            IAM_USER_ACTOR = :iam_user_actor
            ROOT_USER_ACTOR = :root_user_actor

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsCallerIdentity::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String] :issuer The person's identity provider.
          #
          #   @option args [String] :subject The person's subject at that identity provider.
          #
          #   @option args [String] :arn The IAM role's ARN.
          #
          #   @option args [String] :role_id The IAM role's unique ID.
          #
          #   @option args [String] :iam_user_id The IAM user's unique ID.
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsPersonActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRoleActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsIAMUserActor, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsRootUserActor]
          def self.new(type:, **args)
            case type.to_sym
            when :person_actor
              Anthropic::Beta::Bedrock::BetaManagedAgentsPersonActor.new(**args)
            when :role_actor
              Anthropic::Beta::Bedrock::BetaManagedAgentsRoleActor.new(**args)
            when :iam_user_actor
              Anthropic::Beta::Bedrock::BetaManagedAgentsIAMUserActor.new(**args)
            when :root_user_actor
              Anthropic::Beta::Bedrock::BetaManagedAgentsRootUserActor.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
