# typed: strong

module Anthropic
  module Resources
    class Beta
      class UserProfiles
        class EligibilityLists
          # Read one version of an eligibility list. Only platforms that Anthropic has
          # approved for this can call it.
          sig do
            params(
              eligibility_list_id: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              workspace_id: String,
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::UserProfiles::BetaEligibilityList)
          end
          def retrieve(
            # The ID of the version to read (`elst_...`).
            eligibility_list_id,
            # This endpoint is in beta: requests must send
            # `platform-efs-attestation-2026-11-05` in this header.
            betas: nil,
            # Optional header to select the Workspace for this request. The value is a
            # Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
            #
            # Only needed for credentials that can act on more than one Workspace. A
            # credential that belongs to a specific Workspace may omit it; if sent, it must
            # match that Workspace.
            workspace_id: nil,
            request_options: {}
          )
          end

          # List the versions of the eligibility list that `policy` names, newest first. To
          # learn whether the newest version has changed from the one you hold, send
          # `limit=1` and compare the `id`. Only platforms that Anthropic has approved for
          # this can call it.
          sig do
            params(
              policy: String,
              limit: Integer,
              page: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              workspace_id: String,
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Internal::PageCursor[
                Anthropic::Beta::UserProfiles::BetaEligibilityList
              ]
            )
          end
          def list(
            # Query param: The policy attestation key that names the list. A value that names
            # no list returns no versions.
            policy:,
            # Query param: The maximum number of versions to return, from 1 to 1000. Defaults
            # to 20.
            limit: nil,
            # Query param: The cursor for the page to return, taken from `next_page` in a
            # previous response.
            #
            # Leave it out to get the first page.
            page: nil,
            # Header param: This endpoint is in beta: requests must send
            # `platform-efs-attestation-2026-11-05` in this header.
            betas: nil,
            # Header param: Optional header to select the Workspace for this request. The
            # value is a Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
            #
            # Only needed for credentials that can act on more than one Workspace. A
            # credential that belongs to a specific Workspace may omit it; if sent, it must
            # match that Workspace.
            workspace_id: nil,
            request_options: {}
          )
          end

          # Download the file of one version of an eligibility list. Compare the copy's
          # length and SHA-256 with the version's `file.size_bytes` and `file.sha256`, and
          # download again if either differs. Only platforms that Anthropic has approved for
          # this can call it.
          sig do
            params(
              eligibility_list_id: String,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              workspace_id: String,
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(StringIO)
          end
          def download(
            # The ID of the version whose file to download (`elst_...`).
            eligibility_list_id,
            # This endpoint is in beta: requests must send
            # `platform-efs-attestation-2026-11-05` in this header.
            betas: nil,
            # Optional header to select the Workspace for this request. The value is a
            # Workspace ID (for example, `wrkspc_011CZkZaBF1tNoB5wlCeusgy`).
            #
            # Only needed for credentials that can act on more than one Workspace. A
            # credential that belongs to a specific Workspace may omit it; if sent, it must
            # match that Workspace.
            workspace_id: nil,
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
