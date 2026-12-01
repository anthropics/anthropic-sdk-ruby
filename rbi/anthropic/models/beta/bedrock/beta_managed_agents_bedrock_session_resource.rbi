# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        # A resource of a session's sandbox on Amazon Bedrock, as returned in API
        # responses.
        module BetaManagedAgentsBedrockSessionResource
          extend Anthropic::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource,
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource,
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3ObjectResource,
                Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathResource
              )
            end

          module Type
            extend Anthropic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            MEMORY_STORE =
              T.let(
                :memory_store,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource::Type::TaggedSymbol
              )
            S3_MOUNT =
              T.let(
                :s3_mount,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource::Type::TaggedSymbol
              )
            S3_OBJECT =
              T.let(
                :s3_object,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource::Type::TaggedSymbol
              )
            SANDBOX_PATH =
              T.let(
                :sandbox_path,
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          sig do
            override.returns(
              T::Array[
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource::Variants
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
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource::Type::OrSymbol,
              id: String,
              created_at: Time,
              description: T.any(String, T.nilable(String)),
              instructions: T.nilable(String),
              updated_at: Time,
              access:
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockMemoryStoreResource::Access::OrSymbol,
              memory_store_id: String,
              name: String,
              is_output: T::Boolean,
              mount_as:
                Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountResource::MountAs::OrSymbol,
              mount_path: String,
              region: String,
              s3_uri: String,
              path: String
            ).returns(
              Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionResource::Variants
            )
          end
          def self.new(
            type:,
            # Unique identifier of the resource.
            id:,
            # When the resource was created.
            created_at:,
            # Description of the memory store when the session was created. Empty string when
            # the store has none.
            description:,
            # Per-attachment guidance for the agent on how to use this store. Null if unset.
            instructions:,
            # When the resource was last updated.
            updated_at:,
            # Access mode for the store. `read_write` if the request didn't set it.
            access: nil,
            # ID of the attached memory store (`memstore_...`).
            memory_store_id: nil,
            # Display name of the memory store when the session was created.
            name: nil,
            # Whether the agent writes finished work here.
            is_output: nil,
            # The mode the folder is mounted in each time the sandbox starts, as set when the
            # session was created. It does not report the folder's current mode.
            mount_as: nil,
            # Where the folder is mounted in the sandbox.
            mount_path: nil,
            # AWS Region of the bucket.
            region: nil,
            # The S3 folder, with `{session_id}` filled in and exactly one trailing `/`.
            s3_uri: nil,
            # Absolute path of the folder or file.
            path: nil
          )
          end
        end
      end
    end
  end
end
