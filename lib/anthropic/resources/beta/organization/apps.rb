# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class Apps
          # @return [Anthropic::Resources::Beta::Organization::Apps::ProjectTagKeys]
          attr_reader :project_tag_keys

          # @return [Anthropic::Resources::Beta::Organization::Apps::Projects]
          attr_reader :projects

          # @api private
          #
          # @param client [Anthropic::Client]
          def initialize(client:)
            @client = client
            @project_tag_keys =
              Anthropic::Resources::Beta::Organization::Apps::ProjectTagKeys.new(client: client)
            @projects = Anthropic::Resources::Beta::Organization::Apps::Projects.new(client: client)
          end
        end
      end
    end
  end
end
