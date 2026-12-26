# typed: strong

module Anthropic
  module Models
    BetaManagedAgentsSkillNotFoundRunError =
      Beta::BetaManagedAgentsSkillNotFoundRunError

    module Beta
      # @deprecated BetaManagedAgentsSkillNotFoundRunError has been renamed to
      # BetaManagedAgentsSkillNotFoundRunErrorObject
      BetaManagedAgentsSkillNotFoundRunError =
        Anthropic::Models::Beta::BetaManagedAgentsSkillNotFoundRunErrorObject
    end
  end
end
