# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaUserProfileEfsFeature < Anthropic::Internal::Type::BaseModel
        # @!attribute status
        #   `active` when Anthropic has approved the entity the profile represents to use
        #   the feature, otherwise `inactive`. `active` does not mean that the feature is
        #   set up or switched on, which is a separate step.
        #
        #   @return [Symbol, Anthropic::Models::Beta::BetaUserProfileEfsFeature::Status]
        required :status, enum: -> { Anthropic::Beta::BetaUserProfileEfsFeature::Status }

        # @!method initialize(status:)
        #   One feature of Enterprise Frontier Safeguards.
        #
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaUserProfileEfsFeature} for more details.
        #
        #   @param status [Symbol, Anthropic::Models::Beta::BetaUserProfileEfsFeature::Status] `active` when Anthropic has approved the entity the profile represents to use th

        # `active` when Anthropic has approved the entity the profile represents to use
        # the feature, otherwise `inactive`. `active` does not mean that the feature is
        # set up or switched on, which is a separate step.
        #
        # @see Anthropic::Models::Beta::BetaUserProfileEfsFeature#status
        module Status
          extend Anthropic::Internal::Type::Enum

          ACTIVE = :active
          INACTIVE = :inactive

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    BetaUserProfileEfsFeature = Beta::BetaUserProfileEfsFeature
  end
end
