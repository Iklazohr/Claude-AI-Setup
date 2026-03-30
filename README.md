# Claude-AI-Setup

A single command to configure Claude AI globally on a new PC. Run once, every session gets the same tools and settings.

## Installation

```bash
curl -fsSL https://raw.githubusercontent.com/Iklazohr/Claude-AI-Setup/main/setup-claude.sh | bash
```

No clone needed. Run once, done forever.

## What it installs (all global)

| # | Tool | Scope | Description |
|---|------|-------|-------------|
| 1 | **Opus Plan Model** | Global config | Opus for planning + Sonnet for writing code (`/model opusplan`) |
| 2 | **[framer-motion](https://www.npmjs.com/package/framer-motion)** | Global npm | Animation library for React (`npm install -g motion`) |
| 3 | **[UI UX Pro Max Skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)** | Global npm | Design intelligence with 161 rules, 67 UI styles, 161 color palettes and 57 font pairings |
| 4 | **[Magic MCP (21st.dev)](https://21st.dev/magic-chat?mcp_section=true)** | User scope MCP | AI-generated UI components via MCP server - available in every session |
| 5 | **[notebooklm-py](https://github.com/teng-lin/notebooklm-py)** | Global pip | Python API for Google NotebookLM (notebooks, sources, audio, chat) |

## Requirements

- **Node.js** and **npm**
- **Python 3.10+** and **pip**
- **Claude Code CLI**

## After installation

Only one manual step: authenticate with Google NotebookLM once:

```bash
notebooklm login
```

Everything else is already configured globally for every Claude Code session.
