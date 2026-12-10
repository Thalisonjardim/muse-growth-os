# ClickUp

- `custom.clickup` connects Muse to ClickUp through its REST API v2. It authenticates with the registered `api_key` credential and calls only `api.clickup.com`.

- Helpers live in `~/workspace/custom-connectors/custom.clickup/bin/`. `client.py` runs one API call as `client.py <METHOD> <PATH> [JSON-BODY]` and prints the JSON response.

## Connect

- The connection was registered with `credentials.request_api_access` and these details. Reuse them to reconnect.

```json
{
  "provider": "clickup",
  "auth_scheme": "api_key",
  "placement": "custom_header:Authorization",
  "api_hosts": ["api.clickup.com"]
}
```

- The credential is a ClickUp personal API token. It starts with `pk_`, never expires, and carries every permission of the account that generated it. Generate it in ClickUp under the avatar, Settings, Apps, API Token, Generate. Send it only through the secure card, never in chat.

- The token goes in the `Authorization` header as a raw string, with no `Bearer` prefix. That is what ClickUp personal tokens require.

- Before the first change in a conversation, prove access with a harmless read:

```text
python3 ~/workspace/custom-connectors/custom.clickup/bin/client.py GET /user
```

## Credentials

- The registered connection holds the credential. Helpers import `/opt/muse/skills/custom-connector-setup/bin/dynamic_credentials.py`, which returns an `hsurr:` surrogate and places it where the provider reads the key. Muse swaps in the real credential only on an approved request to a registered host.

- Never put a key, token, password or cookie in this doc, a helper, a command argument, an environment variable or a log. Never ask the user to paste one in chat.

- Keep redirects disabled on authenticated requests.

- On a 401 or 403, check the request first. Confirm that the helper attached the credential, that the host is registered and that the placement and scopes match.

- Only when a request that carried the credential is still rejected, call `credentials.request_api_access` with the details above and `"reconnect": true`.

## Read the authorized user

- Use this to prove the connection and to confirm whose account the token belongs to. It reads only.

```text
python3 ~/workspace/custom-connectors/custom.clickup/bin/client.py GET /user
```

- The response carries `user.id`, `user.username`, `user.email` and `user.timezone`. Verified 2026-12-10 for the connected user account.

## List workspaces

- Use this to find the workspace that holds the lists. It reads only.

```text
python3 ~/workspace/custom-connectors/custom.clickup/bin/client.py GET /team
```

- The response carries `teams` with `id` and `name` for each workspace. Verified 2026-12-10 with one workspace in the test account.

## List folders and lists in a workspace

- Use this to find where the scripts and tasks live. It reads only.

```text
python3 ~/workspace/custom-connectors/custom.clickup/bin/client.py GET /team/<team_id>/folder
python3 ~/workspace/custom-connectors/custom.clickup/bin/client.py GET /team/<team_id>/list
```

- Folders carry `id`, `name`, `task_count` and their `lists`. Lists carry `id`, `name` and `task_count`. Verified 2026-12-10 in the test workspace with 3 folders and 17 lists.

- The team spaces endpoint returned an empty list for this token even though folders reference a space named Shared with me. Use the folder and list endpoints to navigate, not the spaces endpoint.

## List tasks in a list

- Use this to read the tasks that may hold scripts in their description or comments. It reads only.

```text
python3 ~/workspace/custom-connectors/custom.clickup/bin/client.py GET /list/<list_id>/task
```

- Tasks carry `id`, `name`, `status.status` and `description`. Verified 2026-12-10 for one list with 5 tasks.

## Read one task with comments

- Use this to read a script that lives in a task description or in its comments. It reads only.

```text
python3 ~/workspace/custom-connectors/custom.clickup/bin/client.py GET /task/<task_id>
python3 ~/workspace/custom-connectors/custom.clickup/bin/client.py GET /task/<task_id>/comment
```

- The task response carries `description` and `custom_fields`. The comments response carries each comment with `comment_text`. Untested as of 2026-12-10.

## Recover from errors

- A 401 means the token is missing, malformed or revoked. Check that the helper attached the credential, then ask the user to regenerate the token in ClickUp and reconnect.

- A 429 means the rate limit was hit. ClickUp allows 100 requests per minute per personal token. Wait for the retry window before trying again.

- After a failed or timed-out change, check the current state with a read before trying again, because the first request may have completed.

## Limits

- The connector reads and writes through the ClickUp API v2. Writing operations such as creating or updating tasks have not been run and are untested.

- The token acts with every permission of the account that generated it. Treat every call as acting as the user.

- ClickUp enforces 100 requests per minute per personal token.

## Related skills

- Use `muse.skill_search` to find other skills and `muse.connector_search` to find other connectors.
