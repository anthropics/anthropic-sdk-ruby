# frozen_string_literal: true

require_relative "../../../test_helper"

class Anthropic::Test::Resources::Beta::Organization::IPAllowlistTest < Anthropic::Test::ResourceTest
  def test_retrieve
    response =
      @anthropic.beta.organization.ip_allowlist.retrieve(request_options: {extra_query: {beta: "true"}})

    assert_pattern do
      response => Anthropic::Beta::Organization::BetaIPAllowlist
    end

    assert_pattern do
      response => {
        enforcement: Anthropic::Beta::Organization::BetaIPAllowlistEnforcement,
        ip_ranges: ^(Anthropic::Internal::Type::ArrayOf[String]),
        ip_ranges_version: String,
        type: Symbol
      }
    end
  end

  def test_update_required_params
    response =
      @anthropic.beta.organization.ip_allowlist.update(
        ip_ranges: ["192.0.2.0/24", "2001:db8::/48"],
        ip_ranges_version: "308c1d686d21b8f5ba8ad995ce27a5c68ffb2278b0979e6446406b4fdb02a5ae",
        request_options: {extra_query: {beta: "true"}}
      )

    assert_pattern do
      response => Anthropic::Beta::Organization::BetaIPAllowlist
    end

    assert_pattern do
      response => {
        enforcement: Anthropic::Beta::Organization::BetaIPAllowlistEnforcement,
        ip_ranges: ^(Anthropic::Internal::Type::ArrayOf[String]),
        ip_ranges_version: String,
        type: Symbol
      }
    end
  end
end
