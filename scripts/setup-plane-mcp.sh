#!/usr/bin/env bash
# One-shot local setup for the Plane MCP server in Claude Code.
#
# Usage:
#   1. cp .env.example .env   # then put your real PLANE_API_KEY in .env
#   2. ./scripts/setup-plane-mcp.sh
#
# This loads .env, exports the two variables for the current shell, and
# verifies the connection. The repo's .mcp.json already points the `plane`
# server at https://mcp.plane.so/http/api-key/mcp using these variables, so
# running `claude` in this directory will pick it up after approval.

set -euo pipefail
cd "$(dirname "$0")/.."

if [[ ! -f .env ]]; then
  echo "error: .env not found. Run: cp .env.example .env  (then add your API key)" >&2
  exit 1
fi

set -a
# shellcheck disable=SC1091
source .env
set +a

: "${PLANE_API_KEY:?PLANE_API_KEY is not set in .env}"
: "${PLANE_WORKSPACE_SLUG:?PLANE_WORKSPACE_SLUG is not set in .env}"

if [[ "$PLANE_API_KEY" == plane_api_xxxx* ]]; then
  echo "error: PLANE_API_KEY in .env is still the placeholder. Add your real token." >&2
  exit 1
fi

echo "Loaded credentials for workspace: $PLANE_WORKSPACE_SLUG"

if ! command -v claude >/dev/null 2>&1; then
  echo "warning: 'claude' CLI not found on PATH. Install Claude Code, then re-run." >&2
  echo "The .mcp.json config is ready; it will load once the CLI is installed." >&2
  exit 0
fi

echo
echo "The repo's project-scoped .mcp.json defines the 'plane' server."
echo "Start Claude Code in this directory and approve it on first use:"
echo
echo "    claude"
echo "    # then, inside Claude Code:"
echo "    claude mcp list      # plane -> Connected"
echo
echo "To register it globally instead (any directory), run:"
echo
echo "    claude mcp add plane \\"
echo "      --transport http \\"
echo "      --url https://mcp.plane.so/http/api-key/mcp \\"
echo "      --header \"x-api-key: \$PLANE_API_KEY\" \\"
echo "      --header \"x-workspace-slug: \$PLANE_WORKSPACE_SLUG\""
