# typed: strong

module Anthropic
  module Resources
    class Beta
      class Organization
        class Apps
          sig do
            returns(
              Anthropic::Resources::Beta::Organization::Apps::ProjectTagKeys
            )
          end
          attr_reader :project_tag_keys

          sig do
            returns(Anthropic::Resources::Beta::Organization::Apps::Projects)
          end
          attr_reader :projects

          # @api private
          sig { params(client: Anthropic::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
