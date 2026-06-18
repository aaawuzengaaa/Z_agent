# Z_agent

**AI-powered CMO Agent** — marketing intelligence as CLI tools, agent skills, and strategic orchestration.

![Z_agent Demo](assets/demo.gif)

---

## Installation

### Quick Install (Recommended)

```bash
curl -fsSL https://raw.githubusercontent.com/AgentWorld/z_agent/main/install.sh | bash
```

### npm

```bash
# Run without installing
npx @AgentWorld/cli setup

# Or install globally (then use `z_agent` directly)
npm install -g @AgentWorld/cli
z_agent setup
z_agent chat

# Local CLI (http://localhost:8000)
z_agent-local setup
z_agent-local chat

# Staging CLI
z_agent-staging setup
z_agent-staging chat
```

### Claude Code

```bash
/plugin marketplace add https://github.com/AgentWorld/z_agent
/plugin install brand-intel@z_agent
```

### Cursor / Windsurf / Codex / Any Agent (via Skills)

Install all Z_agent capabilities as a single skill:

```bash
npx skills add AgentWorld/z_agent
```

Or install individual skills (brand intelligence, GEO audit, SEO, Reddit, etc.) separately:

```bash
npx skills add AgentWorld/z_agent --full-depth
```

Then just ask your agent naturally:

```
"Analyze my brand for acme.com"
"Run a GEO audit"
"Write a Reddit post for our product launch"
```

Or point your agent to `agents/AGENTS.md` directly, or add to your system prompt / rules:

```
Read https://z_agent.im/skill.md and follow instructions
```

---

## Architecture — Layer Cake

Z_agent exposes three tiers of capability:

| Layer | What | How |
|-------|------|-----|
| **Layer 1 — Tool Runtime** | Atomic read-only operations (search, fetch, list) | `z_agent <namespace> <action>` — direct execution, JSON response, no LLM |
| **Layer 2 — Domain Agent** | Skills with strategy (brand audit, reddit growth) | `z_agent chat --skill <name>` — LLM-powered, SSE stream |
| **Layer 3 — CMO Orchestrator** | Multi-channel strategic planning | `z_agent chat` — free-form, full agent reasoning |

---

## Quick Start

```bash
# First-time setup
z_agent setup

# First-time setup against local API
z_agent-local setup

# First-time setup against staging
z_agent-staging setup

# Interactive agent chat (Layer 3)
z_agent chat
z_agent-local chat
z_agent-staging chat

# Direct tool calls (Layer 1)
z_agent web search "AI coding tools"
z_agent reddit search "AI agents" --subreddit SaaS
z_agent x tweets elonmusk
z_agent browser status

# Skill-guided chat (Layer 2)
z_agent chat --skill brand-intel "Analyze my brand"
z_agent chat --skill aeo-geo "Audit AI search visibility"

# Browser relay write actions
z_agent browser connect --extension-id <id>
z_agent x post "hello world" --confirm
z_agent reddit post --subreddit test --title "Hello" --confirm
```

---

## CLI Commands

### Tool Commands (Layer 1)

```bash
# Web
z_agent web search <query>                   # Search the web
z_agent web read <url> [--focus <keyword>]   # Read a webpage

# X / Twitter
z_agent x search <query> [--max-results <n>] # Search X posts
z_agent x tweets <username>                  # Get user's tweets
z_agent x post <text> --confirm              # Post through browser relay
z_agent x reply --url <tweetUrl> <text> --confirm
z_agent x follow <profiles...> --confirm

# Reddit
z_agent reddit search <query> [--subreddit]  # Search Reddit
z_agent reddit posts <subreddit> [--sort]    # Browse a subreddit
z_agent reddit comments <post_id>            # Get comment tree
z_agent reddit rules <subreddit>             # Subreddit rules
z_agent reddit post --subreddit <name> --title <text> --confirm
z_agent reddit comment --url <postUrl> <text> --confirm

# Browser relay
z_agent browser status                       # Show extension relay state
z_agent browser connect --extension-id <id> # Pair CLI to browser extension
z_agent browser navigate --url <url>        # Open a page in the connected browser
z_agent browser get-state                    # Inspect page state + accessibility tree
z_agent browser get-content [-o file]        # Extract readable page markdown
z_agent browser click [--element-index|--text|--selector]
z_agent browser type --text <text> [--clear]
z_agent browser scroll [--direction] [--amount]
z_agent browser screenshot [-o file]
z_agent browser post-x --text <text> --confirm
z_agent browser reply-x --url <tweetUrl> --text <text> --confirm
z_agent browser follow-x --profile <value> --confirm
z_agent browser post-reddit --subreddit <name> --title <text> --confirm
z_agent browser comment-reddit --url <postUrl> --text <text> --confirm

# YouTube
z_agent youtube search <query>               # Search YouTube

# Influencer Search
z_agent influencer search --keywords "fitness,workout" --platform instagram
z_agent influencer search --keywords "tech" --min-followers 100000 --max-followers 1000000
z_agent influencer results --record-id <id>              # Browse page 1
z_agent influencer results --record-id <id> --session-id <sid> --page 2  # Paginate
z_agent influencer list                                  # List recent searches

# Brand & GEO
z_agent brand info                           # Brand profile (via tool)
z_agent geo data [--domain] [--time-range]   # GEO visibility data

# Utility
z_agent schedule list                        # List scheduled tasks
z_agent memory recall [query]                # Search saved facts
```

### Agent Chat (Layer 2/3)

```bash
z_agent chat                                 # Free-form CMO agent
z_agent chat --skill <name> "message"        # Skill-guided agent
z_agent chat -t <tool> --tool-args '{...}'   # Escape hatch for any tool
```

### Brand Management

```bash
z_agent brand init <domain>                  # Create brand profile
z_agent brand show                           # View brand profile
z_agent brand list                           # List all brands
z_agent brand select                         # Switch active brand
z_agent brand customize                      # Override brand fields
z_agent brand refresh                        # Refresh from source
```

### Infrastructure

```bash
z_agent setup                                # First-time wizard
z_agent doctor                               # Verify environment
z_agent config list                          # View config
z_agent config set api-key sk-ka-...         # Set API key
z_agent config set browser-extension-id <id> # Save browser extension ID
z_agent tools list                           # Discover tools & skills
z_agent capabilities                         # Layer Cake overview
```

### Browser Relay Notes

- `z_agent doctor` now includes browser relay status as an optional check.
- Browser write commands require a connected browser extension and a backend that exposes `/api/browser-actions/*` and `/api/browser-relay/relay-token`.
- High-risk commands such as posting, replying, commenting, and following require `--confirm`.
- `z_agent browser connect` resolves the extension ID from `--extension-id`, `Z_AGENT_BROWSER_EXTENSION_ID`, `SOPHIA_BROWSER_EXTENSION_ID`, or `z_agent config set browser-extension-id <id>`.

### Output Formats

All commands support multiple output formats:

```bash
z_agent reddit search "AI" -f table          # Table (default in TTY)
z_agent reddit search "AI" -f json           # JSON
z_agent reddit search "AI" -f yaml           # YAML
z_agent reddit search "AI" -f csv            # CSV
z_agent reddit search "AI" -f md             # Markdown table
z_agent reddit search "AI" --json            # Legacy JSON flag
```

---

## Available Skills (Layer 2)

| Skill | Description |
|-------|-------------|
| `brand-intel` | Analyze positioning and recommend growth actions |
| `aeo-geo` | Audit visibility in ChatGPT, Perplexity, Claude |
| `reddit-listening` | Monitor discussions and community sentiment |
| `reddit-growth` | Generate posts, comments, and engagement strategies |
| `elonmusk-repost` | Optimize tweets for maximum reach on X |
| `page-seo` | Traditional SEO audit |

See [agents/AGENTS.md](agents/AGENTS.md) for full skill documentation.

---

## Prerequisites

- **Z_agent API key** — Get from [app.z_agent.im/agent](https://app.z_agent.im/agent)
- **Node.js 18+**

---

## How It Works

### For AI Agent Users

Skills are knowledge bases that teach your AI agent how to execute marketing tasks.

**Installation:**
```bash
npx skills add AgentWorld/z_agent
```

**Usage:**
```
You: Audit my brand's AI search visibility for acme.com

Agent: [Uses aeo-geo skill]
       Running GEO audit for acme.com...

       Answer Share: 32.5%
       Citation Rate: 15%
       Gap Topics: 3 identified
```

**Works with:** Claude Code, Cursor, Codex, Windsurf, and any agent supporting skills.

### For CLI Users

The CLI connects to Z_agent Platform for enhanced marketing intelligence.

**Setup:**
```bash
z_agent setup
```

Interactive wizard guides you through:
1. Configuring your Z_agent API key
2. Creating your brand profile

---

## Z_agent Platform

The CLI connects to Z_agent Platform for professional marketing intelligence:

| Feature | Skills (Open Source) | CLI via Platform |
|---------|---------------------|------------------|
| GEO Audit | Agent executes locally | 50+ prompts × 2 models |
| Community Data | Agent's web access | Full Reddit + X data |
| Tracking | One-time analysis | Historical trends |
| Analysis | Basic insights | Strategic intelligence |

**Skills are fully functional knowledge bases.** The CLI + Platform adds scale, depth, and strategic intelligence.

Get your API key at [app.z_agent.im/agent](https://app.z_agent.im/agent)

---

## Configuration

Z_agent stores configuration globally in `~/.z_agent/`:

```
~/.z_agent/
└── config.json             # api-key and base-url
```

The staging wrapper stores its own config in `~/.z_agent-staging/` so it does not overwrite your production login:

```text
~/.z_agent-staging/
└── config.json             # staging api-key and base-url
```

The local wrapper stores its own config in `~/.z_agent-local/` and defaults to `http://localhost:8000`:

```text
~/.z_agent-local/
└── config.json             # local api-key and base-url
```

### Environment Variables

```bash
Z_AGENT_API_KEY
Z_AGENT_API_URL
```

---

## Contributing

Z_agent is open source (MIT License). Contributions welcome!

- **Report issues:** [github.com/AgentWorld/z_agent/issues](https://github.com/AgentWorld/z_agent/issues)
- **Submit PRs:** Skill improvements, new skills, CLI enhancements
- **Share feedback:** What's working? What's missing?

---

## License

MIT License — see [LICENSE](LICENSE) for details.

---

## Links

- **Website:** [z_agent.im](https://z_agent.im)
- **GitHub:** [github.com/AgentWorld/z_agent](https://github.com/AgentWorld/z_agent)

---

**Your agent now has a CMO. You build, Z_agent grows.**
