# typed: strong

module Anthropic
  module Resources
    class Beta
      class Organization
        class Apps
          class Projects
            sig do
              returns(
                Anthropic::Resources::Beta::Organization::Apps::Projects::Tags
              )
            end
            attr_reader :tags

            # @api private
            sig { params(client: Anthropic::Client).returns(T.attached_class) }
            def self.new(client:)
            end
          end
        end
      end
    end
  end
end
