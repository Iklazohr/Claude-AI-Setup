# Claude-AI-Setup

A single command to configure Claude AI on a new PC with all the tools, skills and MCPs you need.

## Installation

Copy and paste into your terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/Iklazohr/Claude-AI-Setup/main/setup-claude.sh | bash
```

No clone, no manual download. Installs everything automatically.

## What it installs

| # | Tool | Description |
|---|------|-------------|
| 1 | **Opus Plan Model** | Opus for planning + Sonnet for writing code (`/model opusplan`) |
| 2 | **[framer-motion](https://www.npmjs.com/package/framer-motion)** | Animation library for React (`npm install motion`) |
| 3 | **[UI UX Pro Max Skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)** | Design intelligence with 161 rules, 67 UI styles, 161 color palettes and 57 font pairings |
| 4 | **[Magic MCP (21st.dev)](https://21st.dev/magic-chat?mcp_section=true)** | AI-generated UI components via MCP server |
| 5 | **[notebooklm-py](https://github.com/teng-lin/notebooklm-py)** | Python API for Google NotebookLM (notebooks, sources, audio, chat) |

## Requirements

- **Node.js** and **npm**
- **Python 3.10+** and **pip**
- **Claude Code CLI**

## After installation

1. Open Claude Code and run `/model opusplan`
2. Authenticate with Google NotebookLM: `notebooklm login`
3. In a project: `uipro init --ai claude`
