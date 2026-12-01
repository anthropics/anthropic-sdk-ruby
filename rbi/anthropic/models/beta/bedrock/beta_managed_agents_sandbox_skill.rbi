# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        # A folder of skills for the session's sandbox, as returned in API responses.
        module BetaManagedAgentsSandboxSkill
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathSkill,
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountSkill
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SANDBOX_PATH =
              T.let(
                :sandbox_path,
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill::Type::TaggedSymbol
              )
            S3_MOUNT =
              T.let(
                :s3_mount,
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill::Variants
              ]
            )
          end
          def self.variants
          end

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          sig do
            params(
              type:
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill::Type::OrSymbol,
              path: String,
              mount_path: String,
              region: String,
              s3_uri: String
            ).returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxSkill::Variants
            )
          end
          def self.new(
            type:,
            # Absolute path of the folder.
            path: nil,
            # Where the folder is mounted in the sandbox.
            mount_path: nil,
            # AWS Region of the bucket.
            region: nil,
            # The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as
            # written.
            s3_uri: nil
          )
          end
        end
      end
    end
  end
end
