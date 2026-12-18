# typed: strong

module Anthropic
  module Resources
    class Beta
      class Organization
        class Academy
          sig do
            returns(
              Anthropic::Resources::Beta::Organization::Academy::Enrollments
            )
          end
          attr_reader :enrollments

          # @api private
          sig { params(client: Anthropic::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
