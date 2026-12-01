# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsS3ObjectResource < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3ObjectResource,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the resource.
          sig { returns(String) }
          attr_accessor :id

          # When the resource was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # What the file holds. Null if unset.
          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # How the agent should use the file. Null if unset.
          sig { returns(T.nilable(String)) }
          attr_accessor :instructions

          # Full path of the copied file in the sandbox.
          sig { returns(String) }
          attr_accessor :mount_path

          # AWS Region of the bucket.
          sig { returns(String) }
          attr_accessor :region

          # The S3 object, with `{session_id}` filled in.
          sig { returns(String) }
          attr_accessor :s3_uri

          sig { returns(Symbol) }
          attr_accessor :type

          # When the resource was last updated.
          sig { returns(Time) }
          attr_accessor :updated_at

          # One S3 object copied into the session's sandbox.
          sig do
            params(
              id: String,
              created_at: Time,
              description: T.nilable(String),
              instructions: T.nilable(String),
              mount_path: String,
              region: String,
              s3_uri: String,
              updated_at: Time,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier of the resource.
            id:,
            # When the resource was created.
            created_at:,
            # What the file holds. Null if unset.
            description:,
            # How the agent should use the file. Null if unset.
            instructions:,
            # Full path of the copied file in the sandbox.
            mount_path:,
            # AWS Region of the bucket.
            region:,
            # The S3 object, with `{session_id}` filled in.
            s3_uri:,
            # When the resource was last updated.
            updated_at:,
            type: :s3_object
          )
          end

          sig do
            override.returns(
              {
                id: String,
                created_at: Time,
                description: T.nilable(String),
                instructions: T.nilable(String),
                mount_path: String,
                region: String,
                s3_uri: String,
                type: Symbol,
                updated_at: Time
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
