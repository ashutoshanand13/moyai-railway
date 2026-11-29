# Railway template composer settings

Use these when creating the template (Workspace → Templates → New Template). Nothing here is applied automatically.

## Service: `moyai`

- **Source:** GitHub repo `https://github.com/ashutoshanand13/moyai-railway` (branch `main`).
- **Template:** created 29 Nov 2026, private code `oIuhRi` (https://railway.com/deploy/oIuhRi). Service name `moyai`, icon `icon.png` from this repo.
- **Builder:** Dockerfile (from `railway.json`).
- **Public networking:** HTTP, target port `8787`.
- **Health check path:** `/health` (from `railway.json`), timeout 300 s for the first start.
- **Volume:** mount path `/data`.

## Variables

| Name | Value in the template | Notes |
| --- | --- | --- |
| `PORT` | `8787` | |
| `WORKSPACE_PASSWORD` | `${{secret(24, "abcdefghijkmnpqrstuvwxyzABCDEFGHJKLMNPQRSTUVWXYZ23456789")}}` | Generated per deploy. No look-alike characters. |
| `MOYAI_ADMIN_USER` | `admin` | |
| `MOYAI_PUBLIC_URL` | `https://${{RAILWAY_PUBLIC_DOMAIN}}` | Needed, or Moyai's origin check rejects every form submit with 403. |
| `MOYAI_SECURE_COOKIES` | `true` | |
| `LITELLM_API_BASE` | *(required, user fills)* | Description: "HTTPS base URL of your LiteLLM or OpenAI-compatible gateway, ending in /v1." |
| `LITELLM_API_KEY` | *(required, user fills)* | Description: "API key for that gateway." |
| `AGENT_MODEL` | *(required, user fills)* | Description: "Model name as your gateway knows it. Must support the Responses API." |
| `MODAL_TOKEN_ID` | *(required, user fills)* | Description: "From `modal token new`. The agent's computer runs on Modal." |
| `MODAL_TOKEN_SECRET` | *(required, user fills)* | Description: "Modal token secret." |

## Marketplace listing

- **Name:** Moyai
- **Short description:** Background coding agent from the LiteLLM team, always on. (57 characters)
- **Category:** AI/ML
- **Overview:** paste `README.md` from "Deploy and Host Moyai on Railway" down to the end.

## Before publishing

- Own work: no Moyai template on the marketplace (checked 2026-11-29 against all 8,479 templates).
- Tested: deployed from the template with no manual fixes, signed in, and one real task finished (needs a model key and a Modal token).
- Maintained: answer the Template Queue; watch upstream for breaking changes to the `quickstart` image.
