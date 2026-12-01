# typed: strong

module Anthropic
  module Models
    module Beta
      module Bedrock
        class BetaManagedAgentsBedrockModelConfigParams < Anthropic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams,
                Anthropic::Internal::AnyHash
              )
            end

          # The inference profile ID of the model, such as `us.anthropic.claude-sonnet-5-5`.
          sig { returns(String) }
          attr_accessor :id

          # How hard Claude works on each inference call. Accepts a bare level string
          # (`"high"`) or `{"type": "high"}`. When omitted, the model's default level
          # applies, if the model has one. An agent update that omits it and sends the
          # stored model ID keeps the stored level, if the model still accepts that level.
          sig do
            returns(
              T.nilable(
                T.any(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel::OrSymbol,
                  Anthropic::Beta::BetaManagedAgentsEffortLow,
                  Anthropic::Beta::BetaManagedAgentsEffortMedium,
                  Anthropic::Beta::BetaManagedAgentsEffortHigh,
                  Anthropic::Beta::BetaManagedAgentsEffortXhigh,
                  Anthropic::Beta::BetaManagedAgentsEffortMax
                )
              )
            )
          end
          attr_accessor :effort

          # An object that defines additional configuration control over model use
          sig do
            params(
              id: String,
              effort:
                T.nilable(
                  T.any(
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel::OrSymbol,
                    Anthropic::Beta::BetaManagedAgentsEffortLow::OrHash,
                    Anthropic::Beta::BetaManagedAgentsEffortMedium::OrHash,
                    Anthropic::Beta::BetaManagedAgentsEffortHigh::OrHash,
                    Anthropic::Beta::BetaManagedAgentsEffortXhigh::OrHash,
                    Anthropic::Beta::BetaManagedAgentsEffortMax::OrHash
                  )
                )
            ).returns(T.attached_class)
          end
          def self.new(
            # The inference profile ID of the model, such as `us.anthropic.claude-sonnet-5-5`.
            id:,
            # How hard Claude works on each inference call. Accepts a bare level string
            # (`"high"`) or `{"type": "high"}`. When omitted, the model's default level
            # applies, if the model has one. An agent update that omits it and sends the
            # stored model ID keeps the stored level, if the model still accepts that level.
            effort: nil
          )
          end

          sig do
            override.returns(
              {
                id: String,
                effort:
                  T.nilable(
                    T.any(
                      Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel::OrSymbol,
                      Anthropic::Beta::BetaManagedAgentsEffortLow,
                      Anthropic::Beta::BetaManagedAgentsEffortMedium,
                      Anthropic::Beta::BetaManagedAgentsEffortHigh,
                      Anthropic::Beta::BetaManagedAgentsEffortXhigh,
                      Anthropic::Beta::BetaManagedAgentsEffortMax
                    )
                  )
              }
            )
          end
          def to_hash
          end

          # How hard Claude works on each inference call. Accepts a bare level string
          # (`"high"`) or `{"type": "high"}`. When omitted, the model's default level
          # applies, if the model has one. An agent update that omits it and sends the
          # stored model ID keeps the stored level, if the model still accepts that level.
          module Effort
            extend Anthropic::Internal::Type::Union

            Variants =
              T.type_alias do
                T.any(
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel::TaggedSymbol,
                  Anthropic::Beta::BetaManagedAgentsEffortLow,
                  Anthropic::Beta::BetaManagedAgentsEffortMedium,
                  Anthropic::Beta::BetaManagedAgentsEffortHigh,
                  Anthropic::Beta::BetaManagedAgentsEffortXhigh,
                  Anthropic::Beta::BetaManagedAgentsEffortMax
                )
              end

            # How hard Claude works on each turn. Higher levels favor reasoning depth over
            # latency. Not all models accept every level; invalid combinations are rejected at
            # create time.
            module BetaManagedAgentsEffortLevel
              extend Anthropic::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Low effort. Favors latency over reasoning depth.
              LOW =
                T.let(
                  :low,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel::TaggedSymbol
                )

              # Medium effort. Balances latency and reasoning depth.
              MEDIUM =
                T.let(
                  :medium,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel::TaggedSymbol
                )

              # High effort. Favors reasoning depth.
              HIGH =
                T.let(
                  :high,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel::TaggedSymbol
                )

              # Extra-high effort. Not all models accept this level.
              XHIGH =
                T.let(
                  :xhigh,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel::TaggedSymbol
                )

              # Maximum effort. Favors reasoning depth over latency.
              MAX =
                T.let(
                  :max,
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::BetaManagedAgentsEffortLevel::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            sig do
              override.returns(
                T::Array[
                  Anthropic::Beta::Bedrock::BetaManagedAgentsBedrockModelConfigParams::Effort::Variants
                ]
              )
            end
            def self.variants
            end
          end
        end
      end
    end
  end
end
