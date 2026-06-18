# Z_agent

**AI-powered CMO Agent** — marketing intelligence as CLI tools, agent skills, and strategic orchestration.

![Z_agent Demo](assets/demo.gif)

---

## Installation

### Quick Install (Recommended)

```bash
curl -fsSL https://raw.githubusercontent.com/aaawuzengaaa/Z_agent/main/install.sh | bash
```

### npm

```bash
# Run without installing
npx @Z_agent/cli setup

# Or install globally (then use `Z_agent` directly)
npm install -g @Z_agent/cli
Z_agent setup
Z_agent chat

# Local CLI (http://localhost:8000)
Z_agent-local setup
Z_agent-local chat

# Staging CLI
Z_agent-staging setup
Z_agent-staging chat
```

### Claude Code

```bash
/plugin marketplace add https://github.com/aaawuzengaaa/Z_agent
/plugin install brand-intel@Z_agent
```

### Cursor / Windsurf / Codex / Any Agent (via Skills)

Install all Z_agent capabilities as a single skill:

```bash
npx skills add Z_agent
```

Or install individual skills (brand intelligence, GEO audit, SEO, Reddit, etc.) separately:

```bash
npx skills add Z_agent --full-depth
```

Then just ask your agent naturally:

```
"Analyze my brand for acme.com"
"Run a GEO audit"
"Write a Reddit post for our product launch"
```

Or point your agent to `agents/AGENTS.md` directly, or add to your system prompt / rules:

```
Read https://Z_agent.im/skill.md and follow instructions
```

---

## Architecture — Layer Cake

Z_agent exposes three tiers of capability:

| Layer | What | How |
|-------|------|-----|
| **Layer 1 — Tool Runtime** | Atomic read-only operations (search, fetch, list) | `Z_agent <namespace> <action>` — direct execution, JSON response, no LLM |
| **Layer 2 — Domain Agent** | Skills with strategy (brand audit, reddit growth) | `Z_agent chat --skill <name>` — LLM-powered, SSE stream |
| **Layer 3 — CMO Orchestrator** | Multi-channel strategic planning | `Z_agent chat` — free-form, full agent reasoning |

---

## Quick Start

```bash
# First-time setup
Z_agent setup

# First-time setup against local API
Z_agent-local setup

# First-time setup against staging
Z_agent-staging setup

# Interactive agent chat (Layer 3)
Z_agent chat
Z_agent-local chat
Z_agent-staging chat

# Direct tool calls (Layer 1)
Z_agent web search "AI coding tools"
Z_agent reddit search "AI agents" --subreddit SaaS
Z_agent x tweets elonmusk
Z_agent browser status

# Skill-guided chat (Layer 2)
Z_agent chat --skill brand-intel "Analyze my brand"
Z_agent chat --skill aeo-geo "Audit AI search visibility"

# Browser relay write actions
Z_agent browser connect --extension-id <id>
Z_agent x post "hello world" --confirm
Z_agent reddit post --subreddit test --title "Hello" --confirm
```

---

## CLI Commands

### Tool Commands (Layer 1)

```bash
# Web
Z_agent web search <query>                   # Search the web
Z_agent web read <url> [--focus <keyword>]   # Read a webpage

# X / Twitter
Z_agent x search <query> [--max-results <n>] # Search X posts
Z_agent x tweets <username>                  # Get user's tweets
Z_agent x post <text> --confirm              # Post through browser relay
Z_agent x reply --url <tweetUrl> <text> --confirm
Z_agent x follow <profiles...> --confirm

# Reddit
Z_agent reddit search <query> [--subreddit]  # Search Reddit
Z_agent reddit posts <subreddit> [--sort]    # Browse a subreddit
Z_agent reddit comments <post_id>            # Get comment tree
Z_agent reddit rules <subreddit>             # Subreddit rules
Z_agent reddit post --subreddit <name> --title <text> --confirm
Z_agent reddit comment --url <postUrl> <text> --confirm

# Browser relay
Z_agent browser status                       # Show extension relay state
Z_agent browser connect --extension-id <id> # Pair CLI to browser extension
Z_agent browser navigate --url <url>        # Open a page in the connected browser
Z_agent browser get-state                    # Inspect page state + accessibility tree
Z_agent browser get-content [-o file]        # Extract readable page markdown
Z_agent browser click [--element-index|--text|--selector]
Z_agent browser type --text <text> [--clear]
Z_agent browser scroll [--direction] [--amount]
Z_agent browser screenshot [-o file]
Z_agent browser post-x --text <text> --confirm
Z_agent browser reply-x --url <tweetUrl> --text <text> --confirm
Z_agent browser follow-x --profile <value> --confirm
Z_agent browser post-reddit --subreddit <name> --title <text> --confirm
Z_agent browser comment-reddit --url <postUrl> --text <text> --confirm

# YouTube
Z_agent youtube search <query>               # Search YouTube

# Influencer Search
Z_agent influencer search --keywords "fitness,workout" --platform instagram
Z_agent influencer search --keywords "tech" --min-followers 100000 --max-followers 1000000
Z_agent influencer results --record-id <id>              # Browse page 1
Z_agent influencer results --record-id <id> --session-id <sid> --page 2  # Paginate
Z_agent influencer list                                  # List recent searches

# Brand & GEO
Z_agent brand info                           # Brand profile (via tool)
Z_agent geo data [--domain] [--time-range]   # GEO visibility data

# Utility
Z_agent schedule list                        # List scheduled tasks
Z_agent memory recall [query]                # Search saved facts
```

### Agent Chat (Layer 2/3)

```bash
Z_agent chat                                 # Free-form CMO agent
Z_agent chat --skill <name> "message"        # Skill-guided agent
Z_agent chat -t <tool> --tool-args '{...}'   # Escape hatch for any tool
```

### Brand Management

```bash
Z_agent brand init <domain>                  # Create brand profile
Z_agent brand show                           # View brand profile
Z_agent brand list                           # List all brands
Z_agent brand select                         # Switch active brand
Z_agent brand customize                      # Override brand fields
Z_agent brand refresh                        # Refresh from source
```

### Infrastructure

```bash
Z_agent setup                                # First-time wizard
Z_agent doctor                               # Verify environment
Z_agent config list                          # View config
Z_agent config set api-key sk-ka-...         # Set API key
Z_agent config set browser-extension-id <id> # Save browser extension ID
Z_agent tools list                           # Discover tools & skills
Z_agent capabilities                         # Layer Cake overview
```

### Browser Relay Notes

- `Z_agent doctor` now includes browser relay status as an optional check.
- Browser write commands require a connected browser extension and a backend that exposes `/api/browser-actions/*` and `/api/browser-relay/relay-token`.
- High-risk commands such as posting, replying, commenting, and following require `--confirm`.
- `Z_agent browser connect` resolves the extension ID from `--extension-id`, `Z_AGENT_BROWSER_EXTENSION_ID`, `SOPHIA_BROWSER_EXTENSION_ID`, or `Z_agent config set browser-extension-id <id>`.

### Output Formats

All commands support multiple output formats:

```bash
Z_agent reddit search "AI" -f table          # Table (default in TTY)
Z_agent reddit search "AI" -f json           # JSON
Z_agent reddit search "AI" -f yaml           # YAML
Z_agent reddit search "AI" -f csv            # CSV
Z_agent reddit search "AI" -f md             # Markdown table
Z_agent reddit search "AI" --json            # Legacy JSON flag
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

- **Z_agent API key** — Get from [app.Z_agent.im/agent](https://app.Z_agent.im/agent)
- **Node.js 18+**

---

## How It Works

### For AI Agent Users

Skills are knowledge bases that teach your AI agent how to execute marketing tasks.

**Installation:**
```bash
npx skills add AgentWorld/Z_agent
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
Z_agent setup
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

Get your API key at [app.Z_agent.im/agent](https://app.Z_agent.im/agent)

---

## Configuration

Z_agent stores configuration globally in `~/.Z_agent/`:

```
~/.Z_agent/
└── config.json             # api-key and base-url
```

The staging wrapper stores its own config in `~/.Z_agent-staging/` so it does not overwrite your production login:

```text
~/.Z_agent-staging/
└── config.json             # staging api-key and base-url
```

The local wrapper stores its own config in `~/.Z_agent-local/` and defaults to `http://localhost:8000`:

```text
~/.Z_agent-local/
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

- **Report issues:** [github.com/AgentWorld/Z_agent/issues](https://github.com/aaawuzengaaa/Z_agent/issues)
- **Submit PRs:** Skill improvements, new skills, CLI enhancements
- **Share feedback:** What's working? What's missing?

---

## License

MIT License — see [LICENSE](LICENSE) for details.

---

## Links

- **Website:** [Z_agent.im](https://Z_agent.im)
- **GitHub:** [github.com/aaawuzengaaa/Z_agent](https://github.com/aaawuzengaaa/Z_agent/issues)

---

**Your agent now has a CMO. You build, Z_agent grows.**
