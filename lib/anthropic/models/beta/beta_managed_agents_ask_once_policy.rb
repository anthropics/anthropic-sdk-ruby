# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      class BetaManagedAgentsAskOncePolicy < Anthropic::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, :ask_once]
        required :type, const: :ask_once

        # @!method initialize(type: :ask_once)
        #   The agent asks for confirmation once for each version of a skill in a session.
        #
        #   @param type [Symbol, :ask_once]
      end
    end

    BetaManagedAgentsAskOncePolicy = Beta::BetaManagedAgentsAskOncePolicy
  end
end
