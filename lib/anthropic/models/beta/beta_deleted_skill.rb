# frozen_string_literal: true

module Anthropic
  module Models
    module Beta
      # @see Anthropic::Resources::Beta::Skills#delete
      class BetaDeletedSkill < Anthropic::Internal::Type::BaseModel
        # @!attribute id
        #   @deprecated Use `skill_id` instead; `id` always has the same value.
        #
        #   Unique identifier for the skill.
        #
        #   The format and length of IDs may change over time.
        #
        #   @return [String]
        required :id, String

        # @!attribute skill_id
        #   ID of the deleted Skill.
        #
        #   @return [String]
        required :skill_id, String

        # @!attribute type
        #   Deleted object type.
        #
        #   For Skills, this is always `"skill_deleted"`.
        #
        #   @return [Symbol, :skill_deleted]
        required :type, const: :skill_deleted

        # @!method initialize(id:, skill_id:, type: :skill_deleted)
        #   Some parameter documentations has been truncated, see
        #   {Anthropic::Models::Beta::BetaDeletedSkill} for more details.
        #
        #   @param id [String] Unique identifier for the skill.
        #
        #   @param skill_id [String] ID of the deleted Skill.
        #
        #   @param type [Symbol, :skill_deleted] Deleted object type.
      end
    end

    BetaDeletedSkill = Beta::BetaDeletedSkill
  end
end
