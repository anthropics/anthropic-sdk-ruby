# typed: strong

module Anthropic
  module Resources
    class Beta
      class Organization
        class ComplianceSettings
          # Retrieve your organization's Compliance Settings.
          #
          # Compliance Settings is a singleton resource: there is exactly one per
          # organization, addressed without an identifier. The `state` field reflects
          # whether the Compliance API is enabled. An organization with a parent
          # organization reads the state inherited from the parent's configuration.
          sig do
            params(
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Organization::BetaComplianceSettings)
          end
          def retrieve(
            # Optional. Send `efs-2026-10-01` in this header to use this endpoint's beta
            # features: additional parameters, accepted values and response fields.
            betas: nil,
            request_options: {}
          )
          end

          # Update your organization's Compliance Settings.
          #
          # Setting `state` to `enabled` turns on the Compliance API and begins capturing
          # organization activity events. Setting it to `disabled` turns both off. Access
          # Transparency events are an exception: they are still captured while the
          # Compliance API is disabled, and the Compliance API activity feed returns them
          # once it is enabled again. `state` reflects whether the Compliance API is
          # enabled.
          #
          # A request that sets `state` to its current value succeeds and leaves the
          # resource unchanged. Automated provisioning never disables compliance settings.
          #
          # A `disabled` request that would turn the Compliance API off can be refused with
          # a 400 error (`error_code` `compliance_api_in_use`) if the organization has a
          # feature that requires it. The error message says which feature.
          sig do
            params(
              state:
                T.any(
                  Anthropic::Beta::Organization::BetaComplianceSettingsStateEnabledParam::OrHash,
                  Anthropic::Beta::Organization::BetaComplianceSettingsStateDisabledParam::OrHash
                ),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Organization::BetaComplianceSettings)
          end
          def update(
            # Body param: Desired state. Accepts the string shorthand "enabled" or "disabled"
            # in place of the object form; the response always returns the canonical object
            # form.
            state:,
            # Header param: Optional. Send `efs-2026-10-01` in this header to use this
            # endpoint's beta features: additional parameters, accepted values and response
            # fields.
            betas: nil,
            request_options: {}
          )
          end

          # @api private
          sig { params(client: Anthropic::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end
      end
    end
  end
end
