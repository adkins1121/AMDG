# Plane MCP Server (Claude Code)

This repo is configured to connect Claude Code to the [Plane](https://plane.so)
MCP server so you can manage work items, projects, cycles, and modules from
Claude Code.

The connection is defined in [`.mcp.json`](../.mcp.json) at the repo root using
**HTTP transport** with **API-key authentication**. Secrets are **not** stored
in git — they are read from environment variables.

## What's configured

```jsonc
{
  "mcpServers": {
    "plane": {
      "type": "http",
      "url": "https://mcp.plane.so/http/api-key/mcp",
      "headers": {
        "x-api-key": "${PLANE_API_KEY}",
        "x-workspace-slug": "${PLANE_WORKSPACE_SLUG}"
      }
    }
  }
}
```

## One-time setup

### 1. Create a Plane API token

In Plane Cloud: **Profile → Settings → Personal access tokens** (or
**Workspace Settings → API tokens**) → **Add token** → copy the value. The token
is shown only once.

### 2. Find your workspace slug

It's the segment in your Plane URL: `https://app.plane.so/<workspace-slug>/...`

For this workspace the slug is **`atlas-medical-data-group`**
(`https://app.plane.so/atlas-medical-data-group/`).

### 3. Set the environment variables

These two variables must be present in the environment where Claude Code runs.

**Local (shell):**

```bash
export PLANE_API_KEY="plane_api_xxxxxxxxxxxxxxxx"
export PLANE_WORKSPACE_SLUG="your-workspace-slug"
```

**Claude Code on the web:** add `PLANE_API_KEY` and `PLANE_WORKSPACE_SLUG` to
your environment's configured environment variables / secrets.

### 4. Approve the server

Because `.mcp.json` is a project-scoped config, Claude Code will prompt you to
approve the `plane` server the first time you use it. Approve it once.

## ⚠️ Network access note (Claude Code on the web)

The **remote** "Claude Code on the web" environment enforces an egress policy
that currently **blocks `mcp.plane.so`** (CONNECT returns 403). As a result the
`plane` MCP server will **not** connect from web sessions until `mcp.plane.so`
is added to the environment's allowed hosts.

- **Local Claude Code:** works as soon as the two env vars above are set.
- **Web sessions:** allow `mcp.plane.so` in your environment's network policy
  first. See <https://code.claude.com/docs/en/claude-code-on-the-web>.

## Verify

```bash
claude mcp list          # plane should appear and connect
claude mcp get plane     # shows the resolved config
```

## Alternative: add it manually instead of via .mcp.json

```bash
claude mcp add plane \
  --transport http \
  --url https://mcp.plane.so/http/api-key/mcp \
  --header "x-api-key: $PLANE_API_KEY" \
  --header "x-workspace-slug: $PLANE_WORKSPACE_SLUG"
```

## Reference

- Plane docs: <https://developers.plane.so/dev-tools/mcp-server-claude-code>
- Plane MCP server overview: <https://developers.plane.so/dev-tools/mcp-server>
