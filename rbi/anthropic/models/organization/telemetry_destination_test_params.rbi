# typed: strong

module Anthropic
  module Models
    module Organization
      class TelemetryDestinationTestParams < Anthropic::Internal::Type::BaseModel
        extend Anthropic::Internal::Type::RequestParameters::Converter
        include Anthropic::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Anthropic::Organization::TelemetryDestinationTestParams,
              Anthropic::Internal::AnyHash
            )
          end

        # ID of the destination to test (starts with `tdst_`).
        sig { returns(String) }
        attr_accessor :destination_id

        sig do
          params(
            destination_id: String,
            request_options: Anthropic::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # ID of the destination to test (starts with `tdst_`).
          destination_id:,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              destination_id: String,
              request_options: Anthropic::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
