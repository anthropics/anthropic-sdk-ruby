# typed: strong

module Anthropic
  module Models
    module Beta
      module Organization
        class BetaAnalyticsChatCoworkUnifiedChatMetrics < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Organization::BetaAnalyticsChatCoworkUnifiedChatMetrics,
                Anthropic::Internal::AnyHash
              )
            end

          # Same measure as `chat_metrics.connectors_used_count`, for activity recorded
          # while members had Chat and Cowork unified turned on.
          sig { returns(Integer) }
          attr_accessor :connectors_used_count

          # Same measure as `chat_metrics.distinct_artifacts_created_count`, for activity
          # recorded while members had Chat and Cowork unified turned on. Exact in
          # date-range mode: a creation belongs to exactly one day, so the per-day counts
          # never overlap and their sum over the window is the exact count of distinct
          # creations in it.
          sig { returns(Integer) }
          attr_accessor :distinct_artifacts_created_count

          # Same measure as `chat_metrics.distinct_connectors_used_count`, for activity
          # recorded while members had Chat and Cowork unified turned on. Approximate (HLL,
          # typical error <2%) in date-range mode. Null on aggregated rows where a distinct
          # count cannot be computed.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :distinct_connectors_used_count

          # Number of distinct chat conversations the user participated in while they had
          # Chat and Cowork unified turned on. A chat can be left out on a day when all its
          # messages count in `sessions.message_count`. Approximate (HLL, typical error <2%)
          # in date-range mode. Null on aggregated rows where a distinct count cannot be
          # computed.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :distinct_conversation_count

          # Number of distinct files linked to the user while they had Chat and Cowork
          # unified turned on, such as files they upload and images Claude's tools return
          # while it works. Unlike `chat_metrics.distinct_files_uploaded_count`, it often
          # includes files Claude delivers to them in Chat. Long text pasted into Chat
          # usually counts as one file. Approximate (HLL, typical error <2%) in date-range
          # mode. Null on aggregated rows where a distinct count cannot be computed.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :distinct_files_uploaded_count

          # Same measure as `chat_metrics.distinct_projects_created_count`, for activity
          # recorded while members had Chat and Cowork unified turned on. Exact in
          # date-range mode: a creation belongs to exactly one day, so the per-day counts
          # never overlap and their sum over the window is the exact count of distinct
          # creations in it.
          sig { returns(Integer) }
          attr_accessor :distinct_projects_created_count

          # Same measure as `chat_metrics.distinct_projects_used_count`, for activity
          # recorded while members had Chat and Cowork unified turned on. Approximate (HLL,
          # typical error <2%) in date-range mode. Null on aggregated rows where a distinct
          # count cannot be computed.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :distinct_projects_used_count

          # Always null: shared-artifact views are not currently measured.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :distinct_shared_artifacts_viewed_count

          # Same measure as `chat_metrics.distinct_skills_used_count`, for activity recorded
          # while members had Chat and Cowork unified turned on. Approximate (HLL, typical
          # error <2%) in date-range mode. Null on aggregated rows where a distinct count
          # cannot be computed.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :distinct_skills_used_count

          # Number of chat messages sent while members had Chat and Cowork unified turned
          # on. A chat can start counting as a Cowork session, for example when Claude runs
          # code or edits a file in it. Later messages in that chat can then count in
          # `sessions.message_count` instead of here. So don't compare this count directly
          # with `chat_metrics.message_count`.
          sig { returns(Integer) }
          attr_accessor :message_count

          # Same measure as `chat_metrics.shared_conversations_viewed_count`, for activity
          # recorded while members had Chat and Cowork unified turned on.
          sig { returns(Integer) }
          attr_accessor :shared_conversations_viewed_count

          # Number of chat messages that used extended thinking while members had Chat and
          # Cowork unified turned on. It leaves out messages that count in
          # `sessions.message_count`, and `sessions` has no thinking count.
          sig { returns(Integer) }
          attr_accessor :thinking_message_count

          # Chat activity recorded while members had Chat and Cowork unified turned on.
          sig do
            params(
              connectors_used_count: Integer,
              distinct_artifacts_created_count: Integer,
              distinct_connectors_used_count: T.nilable(Integer),
              distinct_conversation_count: T.nilable(Integer),
              distinct_files_uploaded_count: T.nilable(Integer),
              distinct_projects_created_count: Integer,
              distinct_projects_used_count: T.nilable(Integer),
              distinct_shared_artifacts_viewed_count: T.nilable(Integer),
              distinct_skills_used_count: T.nilable(Integer),
              message_count: Integer,
              shared_conversations_viewed_count: Integer,
              thinking_message_count: Integer
            ).returns(T.attached_class)
          end
          def self.new(
            # Same measure as `chat_metrics.connectors_used_count`, for activity recorded
            # while members had Chat and Cowork unified turned on.
            connectors_used_count:,
            # Same measure as `chat_metrics.distinct_artifacts_created_count`, for activity
            # recorded while members had Chat and Cowork unified turned on. Exact in
            # date-range mode: a creation belongs to exactly one day, so the per-day counts
            # never overlap and their sum over the window is the exact count of distinct
            # creations in it.
            distinct_artifacts_created_count:,
            # Same measure as `chat_metrics.distinct_connectors_used_count`, for activity
            # recorded while members had Chat and Cowork unified turned on. Approximate (HLL,
            # typical error <2%) in date-range mode. Null on aggregated rows where a distinct
            # count cannot be computed.
            distinct_connectors_used_count:,
            # Number of distinct chat conversations the user participated in while they had
            # Chat and Cowork unified turned on. A chat can be left out on a day when all its
            # messages count in `sessions.message_count`. Approximate (HLL, typical error <2%)
            # in date-range mode. Null on aggregated rows where a distinct count cannot be
            # computed.
            distinct_conversation_count:,
            # Number of distinct files linked to the user while they had Chat and Cowork
            # unified turned on, such as files they upload and images Claude's tools return
            # while it works. Unlike `chat_metrics.distinct_files_uploaded_count`, it often
            # includes files Claude delivers to them in Chat. Long text pasted into Chat
            # usually counts as one file. Approximate (HLL, typical error <2%) in date-range
            # mode. Null on aggregated rows where a distinct count cannot be computed.
            distinct_files_uploaded_count:,
            # Same measure as `chat_metrics.distinct_projects_created_count`, for activity
            # recorded while members had Chat and Cowork unified turned on. Exact in
            # date-range mode: a creation belongs to exactly one day, so the per-day counts
            # never overlap and their sum over the window is the exact count of distinct
            # creations in it.
            distinct_projects_created_count:,
            # Same measure as `chat_metrics.distinct_projects_used_count`, for activity
            # recorded while members had Chat and Cowork unified turned on. Approximate (HLL,
            # typical error <2%) in date-range mode. Null on aggregated rows where a distinct
            # count cannot be computed.
            distinct_projects_used_count:,
            # Always null: shared-artifact views are not currently measured.
            distinct_shared_artifacts_viewed_count:,
            # Same measure as `chat_metrics.distinct_skills_used_count`, for activity recorded
            # while members had Chat and Cowork unified turned on. Approximate (HLL, typical
            # error <2%) in date-range mode. Null on aggregated rows where a distinct count
            # cannot be computed.
            distinct_skills_used_count:,
            # Number of chat messages sent while members had Chat and Cowork unified turned
            # on. A chat can start counting as a Cowork session, for example when Claude runs
            # code or edits a file in it. Later messages in that chat can then count in
            # `sessions.message_count` instead of here. So don't compare this count directly
            # with `chat_metrics.message_count`.
            message_count:,
            # Same measure as `chat_metrics.shared_conversations_viewed_count`, for activity
            # recorded while members had Chat and Cowork unified turned on.
            shared_conversations_viewed_count:,
            # Number of chat messages that used extended thinking while members had Chat and
            # Cowork unified turned on. It leaves out messages that count in
            # `sessions.message_count`, and `sessions` has no thinking count.
            thinking_message_count:
          )
          end

          sig do
            override.returns(
              {
                connectors_used_count: Integer,
                distinct_artifacts_created_count: Integer,
                distinct_connectors_used_count: T.nilable(Integer),
                distinct_conversation_count: T.nilable(Integer),
                distinct_files_uploaded_count: T.nilable(Integer),
                distinct_projects_created_count: Integer,
                distinct_projects_used_count: T.nilable(Integer),
                distinct_shared_artifacts_viewed_count: T.nilable(Integer),
                distinct_skills_used_count: T.nilable(Integer),
                message_count: Integer,
                shared_conversations_viewed_count: Integer,
                thinking_message_count: Integer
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
