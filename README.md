# Claude-AI-Setup

Script per configurare Claude AI su un nuovo PC con tutti i tool, skill e MCP necessari.

## Cosa installa

| # | Tool | Descrizione |
|---|------|-------------|
| 1 | **Modello Opus** | Imposta Claude Opus come modello principale (`/model opus`) |
| 2 | **[framer-motion](https://www.npmjs.com/package/framer-motion)** | Libreria di animazioni per React (`npm install motion`) |
| 3 | **[UI UX Pro Max Skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)** | Design intelligence con 161 regole, 67 stili UI, 161 palette colori e 57 font pairing |
| 4 | **[Magic MCP (21st.dev)](https://21st.dev/magic-chat?mcp_section=true)** | Componenti UI generati da AI tramite MCP server |
| 5 | **[notebooklm-py](https://github.com/teng-lin/notebooklm-py)** | API Python per Google NotebookLM (notebook, fonti, audio, chat) |

## Requisiti

- **Node.js** e **npm** (per framer-motion, UI UX Pro Max, Magic MCP)
- **Python 3.10+** e **pip** (per notebooklm-py)
- **Claude Code CLI** (per configurare Magic MCP)

## Installazione

```bash
git clone https://github.com/iklazohr/claude-ai-setup.git
cd claude-ai-setup
./setup-claude.sh
```

## Dopo l'installazione

1. Apri Claude Code ed esegui `/model opus`
2. Autenticati con Google NotebookLM: `notebooklm login`
3. In un progetto, inizializza UI UX Pro Max: `uipro init --ai claude`
