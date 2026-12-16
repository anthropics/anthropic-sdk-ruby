# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BedrockSessionUpdateParams < Anthropic::Internal::Type::BaseModel
          extend Anthropic::Internal::Type::RequestParameters::Converter
          include Anthropic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BedrockSessionUpdateParams,
                Anthropic::Internal::AnyHash
              )
            end

          # Unique identifier of the session to update.
          sig { returns(String) }
          attr_accessor :session_id

          # Agent configuration update. Only `tools` and `mcp_servers` are updatable
          # mid-session. The session must not be running. Null is treated as absent.
          sig do
            returns(
              T.nilable(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgentUpdate
              )
            )
          end
          attr_reader :agent

          sig do
            params(
              agent:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgentUpdate::OrHash
                )
            ).void
          end
          attr_writer :agent

          # Enforced spend ceiling for the session. Set an object to replace the budget of a
          # session that was created with one, or `null` to remove it; omit this field to
          # keep the budget. A budget cannot be added to a session created without one, and
          # a removed budget cannot be re-added. You can change the budget until the session
          # is terminated. An object fails with a 400 error if its `max_list_cost` is at or
          # below the session's consumed list cost, or if the session has used a model that
          # has no list price. `null` skips those two checks, and changes nothing on a
          # session that has no budget. A change restarts the work that the budget stopped,
          # with no new event from the client. In a session that has an `s3_mount` or
          # `s3_object` resource, restarting the work also starts the sandbox if none is
          # running. If the sandbox does not start, the update still succeeds. In such a
          # session, `session.error` events report a failed mount or copy, or a
          # `working_directory` that cannot be created, and can report other causes. If the
          # service does not support this field, the request fails with a 400 error that
          # names `budget`, even with `null`, and nothing is saved. A retry does not help.
          # To make the other changes, send the request again without this field. The
          # session's budget then stays as it was.
          sig do
            returns(T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit))
          end
          attr_reader :budget

          sig do
            params(
              budget:
                T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash)
            ).void
          end
          attr_writer :budget

          # Changes to the metadata. Set a key to a string to add or replace it, or to null
          # to delete it. Omit this field to keep the metadata as it is. Do not set the
          # whole field to null. It does not clear the metadata: the service either ignores
          # the null or fails the request with a 400 error and saves nothing. To clear the
          # metadata, set each key to null.
          sig { returns(T.nilable(T::Hash[Symbol, T.nilable(String)])) }
          attr_accessor :metadata

          # Human-readable session title. Null leaves the title unchanged.
          sig { returns(T.nilable(String)) }
          attr_accessor :title

          # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
          # header.
          sig do
            returns(
              T.nilable(
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
              )
            )
          end
          attr_reader :betas

          sig do
            params(
              betas: T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)]
            ).void
          end
          attr_writer :betas

          sig do
            params(
              session_id: String,
              agent:
                T.nilable(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgentUpdate::OrHash
                ),
              budget:
                T.nilable(
                  Anthropic::Beta::BetaManagedAgentsBudgetLimit::OrHash
                ),
              metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
              title: T.nilable(String),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier of the session to update.
            session_id:,
            # Agent configuration update. Only `tools` and `mcp_servers` are updatable
            # mid-session. The session must not be running. Null is treated as absent.
            agent: nil,
            # Enforced spend ceiling for the session. Set an object to replace the budget of a
            # session that was created with one, or `null` to remove it; omit this field to
            # keep the budget. A budget cannot be added to a session created without one, and
            # a removed budget cannot be re-added. You can change the budget until the session
            # is terminated. An object fails with a 400 error if its `max_list_cost` is at or
            # below the session's consumed list cost, or if the session has used a model that
            # has no list price. `null` skips those two checks, and changes nothing on a
            # session that has no budget. A change restarts the work that the budget stopped,
            # with no new event from the client. In a session that has an `s3_mount` or
            # `s3_object` resource, restarting the work also starts the sandbox if none is
            # running. If the sandbox does not start, the update still succeeds. In such a
            # session, `session.error` events report a failed mount or copy, or a
            # `working_directory` that cannot be created, and can report other causes. If the
            # service does not support this field, the request fails with a 400 error that
            # names `budget`, even with `null`, and nothing is saved. A retry does not help.
            # To make the other changes, send the request again without this field. The
            # session's budget then stays as it was.
            budget: nil,
            # Changes to the metadata. Set a key to a string to add or replace it, or to null
            # to delete it. Omit this field to keep the metadata as it is. Do not set the
            # whole field to null. It does not clear the metadata: the service either ignores
            # the null or fails the request with a 400 error and saves nothing. To clear the
            # metadata, set each key to null.
            metadata: nil,
            # Human-readable session title. Null leaves the title unchanged.
            title: nil,
            # This endpoint is in beta: requests must send `managed-agents-2026-04-01` in this
            # header.
            betas: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                session_id: String,
                agent:
                  T.nilable(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockSessionAgentUpdate
                  ),
                budget:
                  T.nilable(Anthropic::Beta::BetaManagedAgentsBudgetLimit),
                metadata: T.nilable(T::Hash[Symbol, T.nilable(String)]),
                title: T.nilable(String),
                betas:
                  T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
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
end
