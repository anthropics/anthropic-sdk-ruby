# typed: strong

module Anthropic
  module Resources
    class Beta
      class Organization
        class PluginMarketplaces
          # Retrieve a plugin marketplace by ID.
          #
          # **Accepted credentials:** an Admin API key with the `read:plugins` or
          # `read:org_audit` scope, or a Compliance Access Key with the
          # `read:compliance_org_data` scope. That scope is accepted only while the
          # Compliance API is enabled.
          #
          # **Rate limit:** 300 requests per minute for the organization the key was created
          # in (the parent organization, if the key has no organization of its own), shared
          # by all Plugins API `GET` and validation requests.
          #
          # The `anthropic-beta: ce-plugins-2026-09-01` header is accepted but not required.
          # A request without it must send `anthropic-version`. The Plugins API is available
          # to Claude Enterprise organizations only. It is not available to Claude Platform
          # (Claude Console) organizations, or to organizations with HIPAA readiness
          # enabled.
          sig do
            params(
              marketplace_id: String,
              organization_id: T.nilable(String),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Organization::BetaPluginMarketplace)
          end
          def retrieve(
            # Path param: ID of the plugin marketplace (prefixed `marketplace_`).
            marketplace_id,
            # Query param: For a `read:org_audit` or `read:compliance_org_data` key created
            # for all of a parent organization's linked organizations: a child organization of
            # that parent to read instead of the organization the key was created in, given as
            # the organization's UUID or its `org_`-prefixed ID. A value that is neither
            # returns a 400; an organization that is not a child of the key's parent, or where
            # the Plugins API is not available, returns a 404. Any other key may pass only its
            # own organization's ID here; another organization returns a 404. A key with no
            # organization of its own must always pass `organization_id`.
            organization_id: nil,
            # Header param: Optional header to specify the beta version(s) you want to use.
            betas: nil,
            request_options: {}
          )
          end

          # Set the default installation setting of one of the organization's own plugin
          # marketplaces. Every Plugin in it without a setting of its own gets this default
          # as its organization-wide setting, including Plugins added later.
          #
          # Pass it as `default_installation_preference`. A member's personal marketplace
          # cannot be updated here (403).
          #
          # **Accepted credentials:** an Admin API key with the `write:plugins` scope.
          #
          # **Rate limit:** 60 requests per minute per organization, shared by all Plugins
          # API requests that create, change, or delete something.
          #
          # The `anthropic-beta: ce-plugins-2026-09-01` header is accepted but not required.
          # A request without it must send `anthropic-version`. The Plugins API is available
          # to Claude Enterprise organizations only. It is not available to Claude Platform
          # (Claude Console) organizations, or to organizations with HIPAA readiness
          # enabled.
          sig do
            params(
              marketplace_id: String,
              default_installation_preference:
                Anthropic::Beta::Organization::BetaPluginInstallationPreference::OrSymbol,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(Anthropic::Beta::Organization::BetaPluginMarketplace)
          end
          def update(
            # Path param: ID of the plugin marketplace (prefixed `marketplace_`).
            marketplace_id,
            # Body param: The organization-wide installation setting every Plugin in the
            # marketplace without one of its own gets: one of `required`, `auto_install`,
            # `available`, `not_available`. Once set it can be changed but not removed.
            default_installation_preference:,
            # Header param: Optional header to specify the beta version(s) you want to use.
            betas: nil,
            request_options: {}
          )
          end

          # List the plugin marketplaces Plugins live in, newest first: the organization's
          # own and its members' personal ones.
          #
          # Plugin marketplaces are created, connected to a repository and deleted in
          # claude.ai, not through this API. The organization's library marketplace, the
          # organization-owned `manual` marketplace that uploads go to when no marketplace
          # is named, is created the first time something is put in it and is listed from
          # then on.
          #
          # **Accepted credentials:** an Admin API key with the `read:plugins` or
          # `read:org_audit` scope, or a Compliance Access Key with the
          # `read:compliance_org_data` scope. That scope is accepted only while the
          # Compliance API is enabled.
          #
          # **Rate limit:** 300 requests per minute for the organization the key was created
          # in (the parent organization, if the key has no organization of its own), shared
          # by all Plugins API `GET` and validation requests.
          #
          # The `anthropic-beta: ce-plugins-2026-09-01` header is accepted but not required.
          # A request without it must send `anthropic-version`. The Plugins API is available
          # to Claude Enterprise organizations only. It is not available to Claude Platform
          # (Claude Console) organizations, or to organizations with HIPAA readiness
          # enabled.
          sig do
            params(
              limit: Integer,
              organization_id: T.nilable(String),
              owner_type:
                T.nilable(
                  Anthropic::Beta::Organization::BetaPluginOwnerType::OrSymbol
                ),
              page: T.nilable(String),
              source:
                T.nilable(
                  Anthropic::Beta::Organization::BetaPluginMarketplaceSource::OrSymbol
                ),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Internal::PageCursor[
                Anthropic::Beta::Organization::BetaPluginMarketplace
              ]
            )
          end
          def list(
            # Query param: Number of items to return per page.
            #
            # Defaults to `20`. Ranges from `1` to `1000`.
            limit: nil,
            # Query param: For a `read:org_audit` or `read:compliance_org_data` key created
            # for all of a parent organization's linked organizations: a child organization of
            # that parent to read instead of the organization the key was created in, given as
            # the organization's UUID or its `org_`-prefixed ID. A value that is neither
            # returns a 400; an organization that is not a child of the key's parent, or where
            # the Plugins API is not available, returns a 404. Any other key may pass only its
            # own organization's ID here; another organization returns a 404. A key with no
            # organization of its own must always pass `organization_id`.
            organization_id: nil,
            # Query param: `organization` for the organization's plugin marketplaces, `user`
            # for members' personal plugin marketplaces.
            owner_type: nil,
            # Query param: Optionally set to the `next_page` token from the previous response.
            page: nil,
            # Query param: Only plugin marketplaces with this `source`: `manual` for those
            # whose Plugins are uploaded; `github`, `gitlab` or `public_git` for those
            # synchronized from a Git repository. `directory` (Anthropic's catalog) is never
            # listed here.
            source: nil,
            # Header param: Optional header to specify the beta version(s) you want to use.
            betas: nil,
            request_options: {}
          )
          end

          # Check whether a plugin marketplace, uploaded as a `.zip` of the marketplace
          # directory, would synchronize into claude.ai, without connecting or storing it.
          #
          # To check a public GitHub repository instead, use Validate Plugin Marketplace
          # Repository.
          #
          # The report says whether `marketplace.json` is well-formed, which plugins a
          # synchronization would skip and why, and which plugins have warnings. An archive
          # that cannot be read as a marketplace is reported, not refused: the response is a
          # report with `valid: false`. Plugin sources outside the marketplace are fetched
          # anonymously from GitHub, so a private one is reported as not found or as needing
          # a GitHub sign-in; a source on any other host is not fetched here, and the report
          # notes that it will be checked when the marketplace actually synchronizes.
          #
          # Nothing is recorded on the Compliance API activity feed.
          #
          # For a worked example, see
          # [Validate marketplace content](/docs/en/manage-claude/plugins-api#validate-marketplace-content)
          # in the Plugins API guide.
          #
          # **Accepted credentials:** an Admin API key with the `read:plugins` or
          # `write:plugins` scope; `read:org_audit` and `read:compliance_org_data` do not
          # grant it.
          #
          # **Rate limit:** 10 requests per minute per organization, shared by both
          # validation endpoints. Each request also counts toward the 300 per minute that
          # Plugins API `GET` requests share.
          #
          # The `anthropic-beta: ce-plugins-2026-09-01` header is accepted but not required.
          # A request without it must send `anthropic-version`. The Plugins API is available
          # to Claude Enterprise organizations only. It is not available to Claude Platform
          # (Claude Console) organizations, or to organizations with HIPAA readiness
          # enabled.
          sig do
            params(
              archive: Anthropic::Internal::FileInput,
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Beta::Organization::BetaPluginMarketplaceValidationReport
            )
          end
          def validate_archive(
            # Body param: A .zip of the marketplace directory (its contents at the root, or
            # wrapped in one folder as a Git host's download produces), sent as a file part
            # with a filename; DEFLATE- or STORE-compressed, at most 32 MB. A part sent
            # without a filename, a second archive part, or any other form field is a 400; a
            # larger archive is a 413.
            archive:,
            # Header param: Optional header to specify the beta version(s) you want to use.
            betas: nil,
            request_options: {}
          )
          end

          # Check whether a plugin marketplace held in a public GitHub repository would
          # synchronize into claude.ai, without connecting or storing it.
          #
          # To check a `.zip` of the marketplace directory instead, use Validate Plugin
          # Marketplace Archive.
          #
          # The report says whether `marketplace.json` is well-formed, which plugins a
          # synchronization would skip and why, and which plugins have warnings. A
          # repository that is missing, private, or has no such branch or commit is
          # reported, not refused: the response is a report with `valid: false`. Plugin
          # sources outside the marketplace are fetched anonymously from GitHub, so a
          # private one is reported as not found or as needing a GitHub sign-in; a source on
          # any other host is not fetched here, and the report notes that it will be checked
          # when the marketplace actually synchronizes.
          #
          # Nothing is recorded on the Compliance API activity feed.
          #
          # For a worked example, see
          # [Validate marketplace content](/docs/en/manage-claude/plugins-api#validate-marketplace-content)
          # in the Plugins API guide.
          #
          # **Accepted credentials:** an Admin API key with the `read:plugins` or
          # `write:plugins` scope; `read:org_audit` and `read:compliance_org_data` do not
          # grant it.
          #
          # **Rate limit:** 10 requests per minute per organization, shared by both
          # validation endpoints. Each request also counts toward the 300 per minute that
          # Plugins API `GET` requests share.
          #
          # The `anthropic-beta: ce-plugins-2026-09-01` header is accepted but not required.
          # A request without it must send `anthropic-version`. The Plugins API is available
          # to Claude Enterprise organizations only. It is not available to Claude Platform
          # (Claude Console) organizations, or to organizations with HIPAA readiness
          # enabled.
          sig do
            params(
              repository_url: String,
              ref: T.nilable(String),
              betas:
                T::Array[T.any(Anthropic::AnthropicBeta::OrSymbol, String)],
              request_options: Anthropic::RequestOptions::OrHash
            ).returns(
              Anthropic::Beta::Organization::BetaPluginMarketplaceValidationReport
            )
          end
          def validate_repository(
            # Body param: The `https://` URL of a public repository on github.com that holds
            # the marketplace. A URL longer than 2,048 characters, on any other host or
            # scheme, with a port other than 443 or 80, with credentials in it, or that does
            # not name exactly `owner/repo` (a trailing `.git` or `/` is accepted) is a 400. A
            # private or missing repository is reported in the response, not refused.
            repository_url:,
            # Body param: The branch to validate the tip of, or the full 40-character SHA of
            # the commit to validate. When omitted, the branch a synchronization would read
            # (usually the repository's default branch); if that is not the default branch,
            # the report's `ref` says which branch was read. An empty string, a value longer
            # than 255 characters, or one that contains `..` or a character other than ASCII
            # letters, digits, `.`, `_`, `-`, `+`, and `/`, is a 400. Any other value that is
            # not a 40-character SHA is read as a branch name; if the repository has no such
            # branch, the response is a report with `valid: false`, not a 400.
            ref: nil,
            # Header param: Optional header to specify the beta version(s) you want to use.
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
