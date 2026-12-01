# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsS3MountSkill < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountSkill,
                Anthropic::Internal::AnyHash
              )
            end

          # Where the folder is mounted in the sandbox.
          sig { returns(String) }
          attr_accessor :mount_path

          # AWS Region of the bucket.
          sig { returns(String) }
          attr_accessor :region

          # The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as
          # written.
          sig { returns(String) }
          attr_accessor :s3_uri

          sig { returns(Symbol) }
          attr_accessor :type

          # An S3 folder that contains skills, as returned in API responses.
          sig do
            params(
              mount_path: String,
              region: String,
              s3_uri: String,
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Where the folder is mounted in the sandbox.
            mount_path:,
            # AWS Region of the bucket.
            region:,
            # The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as
            # written.
            s3_uri:,
            type: :s3_mount
          )
          end

          sig do
            override.returns(
              {
                mount_path: String,
                region: String,
                s3_uri: String,
                type: Symbol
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
