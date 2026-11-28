# Routly Fleet

Self-contained opencode API fleet on GitHub Actions.

- **1 orchestrator** (`fleet-orchestrator.yml`) runs a master gateway on a runner,
  exposes it over `bore.pub`, and dispatches node jobs.
- **3 live nodes** (`fleet-node.yml`), each running the OpenAI-compatible gateway
  (`fleet/server.mjs`) on top of the real `opencode` CLI.
- The window is **300 minutes (5 h)**. When it ends the nodes die, the orchestrator
  relaunches itself, and a fresh cycle begins.

## Public API

Once a cycle is up, the master prints a URL like `http://bore.pub:PORT`:

- `GET  /`                     → dashboard
- `GET  /v1/models`            → models
- `POST /v1/chat/completions`  → OpenAI-compatible chat (stream + tools)
- `POST /v1/messages`          → Anthropic-style

No API key required (any value works).

## Client-supplied tools

Built-in tools are disabled. To let the model call tools, the **client** must:

1. send a `system` message declaring the tool contract (so the model does not
   treat the `<fx_tool_call>` wire format as prompt injection), and
2. pass the tools in the request `tools` array, execute them, then send the
   results back as `role: "tool"` messages.

## Manual control

Run the orchestrator from the Actions tab (`Fleet Orchestrator`) with inputs
`duration_min=300`, `node_count=3`, `rpm=0`. It re-launches itself automatically.
