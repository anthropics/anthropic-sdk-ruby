# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # A recorded policy attestation and how the platform established it, discriminated
      # by `type`: `list`, `policy` or `unspecified`. Treat a `type` you do not
      # recognize as `unspecified`; more may be added.
      module BetaUserProfilePolicyAttestation
        extend Anthropic::Internal::Type::Union

        discriminator :type

        # The platform found the end customer in a version of the attestation key's eligibility list.
        variant :list, -> { Anthropic::Beta::BetaUserProfilePolicyAttestationListMatch }

        # The platform itself applied the definition in the attestation key's policy. Only platforms that Anthropic has approved to apply the definition themselves may use this type. Others use `list`.
        variant :policy, -> { Anthropic::Beta::BetaUserProfilePolicyAttestationDefinition }

        # The attestation was recorded without saying how it was established.
        variant :unspecified, -> { Anthropic::Beta::BetaUserProfilePolicyAttestationUnspecified }

        module Type
          extend Anthropic::Internal::Type::Enum

          LIST = :list
          POLICY = :policy
          UNSPECIFIED = :unspecified

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @!method self.variants
        #   @return [Array(Anthropic::Models::Beta::BetaUserProfilePolicyAttestationListMatch, Anthropic::Models::Beta::BetaUserProfilePolicyAttestationDefinition, Anthropic::Models::Beta::BetaUserProfilePolicyAttestationUnspecified)]

        # Creates a new instance of the variant class whose `type` matches the given
        # value, passing the remaining arguments to its constructor.
        #
        # Some parameter documentations has been truncated, see
        # {Anthropic::Models::Beta::BetaUserProfilePolicyAttestation} for more details.
        #
        # @param type [Symbol, Anthropic::Models::Beta::BetaUserProfilePolicyAttestation::Type, String]
        #
        # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
        #
        #   @option args [String] :eligibility_list_id ID of the version of the attestation key's eligibility list in which the platfor
        #
        # @raise [ArgumentError]
        # @return [Anthropic::Models::Beta::BetaUserProfilePolicyAttestationListMatch, Anthropic::Models::Beta::BetaUserProfilePolicyAttestationDefinition, Anthropic::Models::Beta::BetaUserProfilePolicyAttestationUnspecified]
        def self.new(type:, **args)
          case type.to_sym
          when :list
            Anthropic::Beta::BetaUserProfilePolicyAttestationListMatch.new(**args)
          when :policy
            Anthropic::Beta::BetaUserProfilePolicyAttestationDefinition.new(**args)
          when :unspecified
            Anthropic::Beta::BetaUserProfilePolicyAttestationUnspecified.new(**args)
          else
            raise ArgumentError, "unknown type: #{type}"
          end
        end
      end
    end

    BetaUserProfilePolicyAttestation = Beta::BetaUserProfilePolicyAttestation
  end
end
