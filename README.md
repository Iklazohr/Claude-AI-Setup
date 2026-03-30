# Claude-AI-Setup

Un singolo comando per configurare Claude AI su un nuovo PC con tutti i tool, skill e MCP.

## Installazione

Copia e incolla nel terminale:

```bash
curl -fsSL https://raw.githubusercontent.com/Iklazohr/Claude-AI-Setup/main/setup-claude.sh | bash
```

Nessun clone, nessun download manuale. Installa tutto in automatico.

## Cosa installa

| # | Tool | Descrizione |
|---|------|-------------|
| 1 | **Modello Opus Plan** | Opus per pianificare + Sonnet per scrivere codice (`/model opusplan`) |
| 2 | **[framer-motion](https://www.npmjs.com/package/framer-motion)** | Libreria di animazioni per React (`npm install motion`) |
| 3 | **[UI UX Pro Max Skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)** | Design intelligence con 161 regole, 67 stili UI, 161 palette colori e 57 font pairing |
| 4 | **[Magic MCP (21st.dev)](https://21st.dev/magic-chat?mcp_section=true)** | Componenti UI generati da AI tramite MCP server |
| 5 | **[notebooklm-py](https://github.com/teng-lin/notebooklm-py)** | API Python per Google NotebookLM (notebook, fonti, audio, chat) |

## Requisiti

- **Node.js** e **npm**
- **Python 3.10+** e **pip**
- **Claude Code CLI**

## Dopo l'installazione

1. Apri Claude Code ed esegui `/model opusplan`
2. Autenticati con Google NotebookLM: `notebooklm login`
3. In un progetto: `uipro init --ai claude`
