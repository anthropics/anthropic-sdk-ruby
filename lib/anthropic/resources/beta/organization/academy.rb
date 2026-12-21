# frozen_string_literal: true

module Anthropic
  module Resources
    class Beta
      class Organization
        class Academy
          # @return [Anthropic::Resources::Beta::Organization::Academy::Enrollments]
          attr_reader :enrollments

          # @api private
          #
          # @param client [Anthropic::Client]
          def initialize(client:)
            @client = client
            @enrollments = Anthropic::Resources::Beta::Organization::Academy::Enrollments.new(client: client)
          end
        end
      end
    end
  end
end
