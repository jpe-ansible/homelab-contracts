# agent_callers

This role loads the canonical harness gateway identity and memory trust-tier
registry from `files/callers.json`. Consumers read this file rather than keep a
second caller list.

Deployment-specific trust changes are JSON deltas. A consumer merges
`deployment.caller_overrides[id].trust_tier` over this file for that caller id.
An id may be owned by either this registry or the Tofu container roster, never
both; consumers assert that the two sources have no collision.

The default tier is `untrusted`, the safe tier for a caller without a more
specific trust assignment.

The `public` tier is for a caller that only ever handles public content, such as a
sandbox that works on public repositories. A consumer may give that tier routes that
retain prompts; it never grants it what `trusted` holds, and a consumer that tests
for `trusted` treats `public` like any other non-trusted tier.

`gateway_key` defaults to `true`; `false` means the caller holds no agentgateway
key, so the consumer seeds no gateway-key secret leaf for it and gives it no
gateway routes or memory bank. Every public-tier caller must set it to `false`.

## App logins

`files/app_logins.json` lists the apps that hand out one login per agent, and
how each makes the secret behind it (`password`, `generated` or `minted`). A
caller with `app_logins: true` gets its own login in every one of those apps
automatically, so a new app_logins caller needs no per-app change anywhere. An
app turns a caller off by naming it in `caller_opt_out`.

The role publishes `agent_callers_app_logins`, one row per login. Every repo loops
over these rows and derives no names of its own:

| Field | Example | Meaning |
| --- | --- | --- |
| `app` | `vikunja` | The app the login belongs to. |
| `agent` | `duet` | The agent or caller that holds it. |
| `caller` | `true` | True when it comes from an app_logins caller rather than the app's own list. |
| `tier` | `vikunja-duet` | The agent-tier leaf that holds the token. |
| `credential` | `password` | How the secret is made. |
| `login_path` | `vikunja-duet-login` | The leaf holding the password, empty unless `credential` is `password`. |
| `secret_field` | `vikunja_agent_duet_password` | The field the store generates, empty when the app mints it. |
| `token_field` | `VIKUNJA_AGENT_DUET_TOKEN` | The field the token is published under; `agent_token_fields` keeps an older name. |

`agent_callers_app_login_caller_ids` lists the app_logins callers.
