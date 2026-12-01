# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsS3MountResource < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the resource.
          sig { returns(String) }
          attr_accessor :id

          # When the resource was created.
          sig { returns(Time) }
          attr_accessor :created_at

          # What the folder holds. Null if unset.
          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # How the agent should use the folder. Null if unset.
          sig { returns(T.nilable(String)) }
          attr_accessor :instructions

          # Whether the agent writes finished work here.
          sig { returns(T::Boolean) }
          attr_accessor :is_output

          # The mode the folder is mounted in each time the sandbox starts, as set when the
          # session was created. It does not report the folder's current mode.
          sig do
            returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource::MountAs::TaggedSymbol
            )
          end
          attr_accessor :mount_as

          # Where the folder is mounted in the sandbox.
          sig { returns(String) }
          attr_accessor :mount_path

          # AWS Region of the bucket.
          sig { returns(String) }
          attr_accessor :region

          # The S3 folder, with `{session_id}` filled in and exactly one trailing `/`.
          sig { returns(String) }
          attr_accessor :s3_uri

          sig { returns(Symbol) }
          attr_accessor :type

          # When the resource was last updated.
          sig { returns(Time) }
          attr_accessor :updated_at

          # An S3 folder mounted into the session's sandbox.
          sig do
            params(
              id: String,
              created_at: Time,
              description: T.nilable(String),
              instructions: T.nilable(String),
              is_output: T::Boolean,
              mount_as:
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource::MountAs::OrSymbol,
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
            # What the folder holds. Null if unset.
            description:,
            # How the agent should use the folder. Null if unset.
            instructions:,
            # Whether the agent writes finished work here.
            is_output:,
            # The mode the folder is mounted in each time the sandbox starts, as set when the
            # session was created. It does not report the folder's current mode.
            mount_as:,
            # Where the folder is mounted in the sandbox.
            mount_path:,
            # AWS Region of the bucket.
            region:,
            # The S3 folder, with `{session_id}` filled in and exactly one trailing `/`.
            s3_uri:,
            # When the resource was last updated.
            updated_at:,
            type: :s3_mount
          )
          end

          sig do
            override.returns(
              {
                id: String,
                created_at: Time,
                description: T.nilable(String),
                instructions: T.nilable(String),
                is_output: T::Boolean,
                mount_as:
                  Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource::MountAs::TaggedSymbol,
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

          # The mode the folder is mounted in each time the sandbox starts, as set when the
          # session was created. It does not report the folder's current mode.
          module MountAs
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource::MountAs
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            READ_WRITE =
              T.let(
                :read_write,
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource::MountAs::TaggedSymbol
              )
            READ_ONLY =
              T.let(
                :read_only,
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource::MountAs::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource::MountAs::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
