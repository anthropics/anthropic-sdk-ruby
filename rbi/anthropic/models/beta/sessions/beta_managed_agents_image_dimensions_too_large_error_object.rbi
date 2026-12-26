# typed: strong

module Anthropic
  module Models
    module Beta
      module Sessions
        class BetaManagedAgentsImageDimensionsTooLargeErrorObject < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject,
                Anthropic::Internal::AnyHash
              )
            end

          # The block's zero-based position in that event's `content`. Null when the
          # position is not known.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :content_index

          # The `id` of the event whose `content` holds the block. Null when the event is
          # not known.
          sig { returns(T.nilable(String)) }
          attr_accessor :event_id

          # Human-readable error description.
          sig { returns(String) }
          attr_accessor :message

          # What the client should do next. Always `retrying`: the session keeps running
          # without the content block.
          sig do
            returns(
              Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject::RetryStatus::Variants
            )
          end
          attr_accessor :retry_status

          sig { returns(Symbol) }
          attr_accessor :type

          # The agent went on without an image, because its width or height is over the
          # limit. The limit is lower on a model request with many images.
          sig do
            params(
              content_index: T.nilable(Integer),
              event_id: T.nilable(String),
              message: String,
              retry_status:
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted::OrHash,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal::OrHash
                ),
              type: Symbol
            ).returns(T.attached_class)
          end
          def self.new(
            # The block's zero-based position in that event's `content`. Null when the
            # position is not known.
            content_index:,
            # The `id` of the event whose `content` holds the block. Null when the event is
            # not known.
            event_id:,
            # Human-readable error description.
            message:,
            # What the client should do next. Always `retrying`: the session keeps running
            # without the content block.
            retry_status:,
            type: :image_dimensions_too_large_error
          )
          end

          sig do
            override.returns(
              {
                content_index: T.nilable(Integer),
                event_id: T.nilable(String),
                message: String,
                retry_status:
                  Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject::RetryStatus::Variants,
                type: Symbol
              }
            )
          end
          def to_hash
          end

          # What the client should do next. Always `retrying`: the session keeps running
          # without the content block.
          module RetryStatus
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusRetrying,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusExhausted,
                  Anthropic::Beta::Sessions::BetaManagedAgentsRetryStatusTerminal
                )
              end

            module Type
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject::RetryStatus::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              RETRYING =
                T.let(
                  :retrying,
                  Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject::RetryStatus::Type::TaggedSymbol
                )
              EXHAUSTED =
                T.let(
                  :exhausted,
                  Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject::RetryStatus::Type::TaggedSymbol
                )
              TERMINAL =
                T.let(
                  :terminal,
                  Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject::RetryStatus::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject::RetryStatus::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject::RetryStatus::Variants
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
                  Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject::RetryStatus::Type::OrSymbol
              ).returns(
                Anthropic::Beta::Sessions::BetaManagedAgentsImageDimensionsTooLargeErrorObject::RetryStatus::Variants
              )
            end
            def self.new(type:)
            end
          end
        end
      end
    end
  end
end
