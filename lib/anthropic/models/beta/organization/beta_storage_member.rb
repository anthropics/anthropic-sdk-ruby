# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      module Organization
        module BetaStorageMember
          extend Anthropic::Internal::Type::Union

          discriminator :type

          # No External Storage for this purpose.
          variant :internal, -> { Anthropic::Beta::Organization::BetaInternalStorage }

          # The organization's External Storage that `external_storage_id` names.
          variant :external, -> { Anthropic::Beta::Organization::BetaExternalStorageMember }

          # The organization's zero data retention applies. For `safeguards_storage` only.
          variant :none, -> { Anthropic::Beta::Organization::BetaNoStorage }

          module Type
            extend Anthropic::Internal::Type::Enum

            INTERNAL = :internal
            EXTERNAL = :external
            NONE = :none

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @!method self.variants
          #   @return [Array(Anthropic::Models::Beta::Organization::BetaInternalStorage, Anthropic::Models::Beta::Organization::BetaExternalStorageMember, Anthropic::Models::Beta::Organization::BetaNoStorage)]

          # Creates a new instance of the variant class whose `type` matches the given
          # value, passing the remaining arguments to its constructor.
          #
          # Some parameter documentations has been truncated, see
          # {Anthropic::Models::Beta::Organization::BetaStorageMember} for more details.
          #
          # @param type [Symbol, Anthropic::Models::Beta::Organization::BetaStorageMember::Type, String]
          #
          # @param args [Hash{Symbol=>Object}] Attributes for the chosen variant.
          #
          #   @option args [String] :external_storage_id The External Storage ID, which starts with `estrg_`.
          #
          # @raise [ArgumentError]
          # @return [Anthropic::Models::Beta::Organization::BetaInternalStorage, Anthropic::Models::Beta::Organization::BetaExternalStorageMember, Anthropic::Models::Beta::Organization::BetaNoStorage]
          def self.new(type:, **args)
            case type.to_sym
            when :internal
              Anthropic::Beta::Organization::BetaInternalStorage.new(**args)
            when :external
              Anthropic::Beta::Organization::BetaExternalStorageMember.new(**args)
            when :none
              Anthropic::Beta::Organization::BetaNoStorage.new(**args)
            else
              raise ArgumentError, "unknown type: #{type}"
            end
          end
        end
      end
    end
  end
end
