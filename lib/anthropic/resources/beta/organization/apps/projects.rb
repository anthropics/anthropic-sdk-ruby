# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class Apps
          class Projects
            # @return [Anthropic::Resources::Beta::Organization::Apps::Projects::Tags]
            attr_reader :tags

            # @api private
            #
            # @param client [Anthropic::Client]
            def initialize(client:)
              @client = client
              @tags = Anthropic::Resources::Beta::Organization::Apps::Projects::Tags.new(client: client)
            end
          end
        end
      end
    end
  end
end
