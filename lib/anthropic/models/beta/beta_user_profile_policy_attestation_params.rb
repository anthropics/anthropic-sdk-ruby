# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # A policy attestation to record and how the platform established it,
      # discriminated by `type`: `list` or `policy`.
      module BetaUserProfilePolicyAttestationParams
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # The platform found the end customer in a version of the attestation key's eligibility list.
        variant :list, -> { Anthropic::Beta::BetaUserProfilePolicyAttestationListMatch }

        # The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.
        variant :policy, -> { Anthropic::Beta::BetaUserProfilePolicyAttestationDefinition }

        module Type
          extend Anthropic::Internal::Type::Enum

          LIST = :list
          POLICY = :policy

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaUserProfilePolicyAttestationListMatch, Anthropic::Models::Beta::BetaUserProfilePolicyAttestationDefinition)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::BetaUserProfilePolicyAttestationParams} for more
        # details.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaUserProfilePolicyAttestationParams::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [String] :eligibility_list_id ID of the version of the attestation key's eligibility list in which the platfor
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaUserProfilePolicyAttestationListMatch, Anthropic::Models::Beta::BetaUserProfilePolicyAttestationDefinition]
        def self.new(type:, **args)
          case type.to_sym
          when :list
            Anthropic::Beta::BetaUserProfilePolicyAttestationListMatch.new(**args)
          when :policy
            Anthropic::Beta::BetaUserProfilePolicyAttestationDefinition.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaUserProfilePolicyAttestationParams = Beta::BetaUserProfilePolicyAttestationParams
  end
end
