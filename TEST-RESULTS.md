# Test results: 29 Nov 2026

Railway project `moyai-template-test` (new project; no other project touched). Image `ghcr.io/berriai/moyai:quickstart` as of 29 Nov 2026. A placeholder model gateway key and no Modal token were used, so no agent task was run.

| Check | Result |
| --- | --- |
| Build | ✅ About 45 seconds (it pulls the upstream image). |
| First start | ✅ Temporal starts on the volume, then Uvicorn on `0.0.0.0:8787`. About 1.5 minutes from container start to `/health` 200. |
| `/health` | ✅ 200 `{"status":"ok","engine":"pydantic-ai","durability":"temporal"}`. |
| Home page | ✅ 200, the Moyai app. |
| API without signing in | ✅ 401 "Sign in to continue." |
| Wrong password | ✅ 401. |
| Login from a foreign `Origin` | ✅ 403 "Origin is not allowed." |
| Right password (`admin` + generated password) | ✅ 200. The session cookie is marked `Secure`, because `MOYAI_SECURE_COOKIES=true`. |
| Signed-in API (`/api/me`, `/api/sessions`) | ✅ 200. The model picker shows the configured `AGENT_MODEL`. |
| `MOYAI_PUBLIC_URL=https://${{RAILWAY_PUBLIC_DOMAIN}}` | ✅ Railway resolved it to the service's domain. |
| Survives restart | ✅ After a redeploy, the same admin user ID signs in. The database and keys persist on the volume. |
| Resources | Running: about 520 MB of memory, near-zero CPU when idle (0.85 vCPU peak at start-up), 158 MB on the volume. That is roughly US$5–6 a month at Railway's list prices. |

Notes:
- Railway marked deploys SUCCESS about 35 seconds before `/health` answered, and returned 502 in between. Set the health check path (`/health`) explicitly in the template composer, and expect a short 502 window during restarts.
- Not tested: a real agent task. That needs a real model gateway key and a Modal token pair.
