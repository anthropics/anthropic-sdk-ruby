# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Bedrock
        # A folder of skills for the session's sandbox, as returned in API responses.
        module BetaManagedAgentsSandboxSkill
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # A folder in the session's sandbox that contains skills, as returned in API responses.
          variant :sandbox_path, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathSkill }

          # An S3 folder that contains skills, as returned in API responses.
          variant :s3_mount, -> { Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountSkill }

          module Type
            extend Anthropic::Internal::Type::Enum

            SANDBOX_PATH = :sandbox_path
            S3_MOUNT = :s3_mount

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkill, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkill)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxSkill} for more
          # details.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxSkill::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String] :path Absolute path of the folder.
          #
          #   @option args [String] :mount_path Where the folder is mounted in the sandbox.
          #
          #   @option args [String] :region AWS Region of the bucket.
          #
          #   @option args [String] :s3_uri The S3 folder, with exactly one trailing `/`. `{session_id}` is returned as writ
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Bedrock::BetaManagedAgentsSandboxPathSkill, Anthropic::Models::Beta::Bedrock::BetaManagedAgentsS3MountSkill]
          def self.new(type:, **args)
            case type.to_sym
            when :sandbox_path
              Anthropic::Beta::Bedrock::BetaManagedAgentsSandboxPathSkill.new(**args)
            when :s3_mount
              Anthropic::Beta::Bedrock::BetaManagedAgentsS3MountSkill.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
