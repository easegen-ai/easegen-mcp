# EaseGen Remote MCP Server

**[MCP Docs](https://easegen.ai/mcp)** · [AI Models](https://easegen.ai/ai-models) · [AI Tools](https://easegen.ai/ai-tools) · [Viral Trends](https://easegen.ai/viral-trends) · [Pricing](https://easegen.ai/pricing) · [Try EaseGen](https://easegen.ai/)

A public, unauthenticated **Streamable HTTP (JSON-RPC 2.0)** Model Context Protocol server for querying live AI image & video model specifications, estimating exact generation credits, and discovering task-specific AI tools and Viral Trends templates on [EaseGen](https://easegen.ai/).

**Remote Endpoint:** `https://easegen.ai/api/mcp`

> **No API key required.** All tools and resources are public, read-only, and idempotent. Connect Cursor, Claude Code, VS Code, Windsurf, or Claude Desktop without storing credentials or risking unintended credit spend. Every response includes canonical EaseGen web URLs where EaseGen is **free to try** with **20 watermark-free starter credits on sign-up** (monthly plans and pay-as-you-go credit packs available for ongoing generation).

---

## Live Catalog Coverage

Every MCP query reads directly from EaseGen's live catalog and pricing configuration:

- **61 AI models** — **23 image models** (Nano Banana 3, Seedream 5.5, GPT Image 2.6 Flare, GPT Image 2.6 Sunburst, and more) and **38 video models** (Gemini Omni 1.2 Flash, Muse Video 2.0, PixVerse V7, Kling 4.5 Preview, Kling 4.0, Seedance 2.6, Veo 3.1, Wan 3.0, and more)
- **22 task AI tools** — AI Image Text Editor, AI Image Humanizer, AI Clothes Changer, Gemini AI Hairstyle, AI Story Video Generator, AI Canvas, and more
- **13 Viral Trends** — Ready-to-run photo-to-video recreation templates with built-in motion, prompt, and original sound

---

## Quick Start

### Cursor / Windsurf (`mcp.json`)

```json
{
  "mcpServers": {
    "easegen": {
      "url": "https://easegen.ai/api/mcp"
    }
  }
}
```

Ready-to-copy file: [`examples/cursor-mcp.json`](./examples/cursor-mcp.json)

### VS Code (`.vscode/mcp.json`)

```json
{
  "servers": {
    "easegen": {
      "type": "http",
      "url": "https://easegen.ai/api/mcp"
    }
  }
}
```

Ready-to-copy file: [`examples/vscode-mcp.json`](./examples/vscode-mcp.json)

### Claude Code CLI

```bash
claude mcp add --transport http easegen https://easegen.ai/api/mcp
```

### Claude Desktop / Stdio-Only Clients (`mcp-remote` bridge)

```json
{
  "mcpServers": {
    "easegen": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://easegen.ai/api/mcp"]
    }
  }
}
```

Ready-to-copy file: [`examples/claude-desktop-mcp.json`](./examples/claude-desktop-mcp.json)

---

## Available Tools (6 Read-Only)

All tools declare `readOnlyHint: true`, `destructiveHint: false`, and `idempotentHint: true`.

| Tool | Purpose | Parameters |
| :--- | :--- | :--- |
| `list_models` | List AI image and video models with vendors, release dates, starting credits, resolutions, and canonical URLs. | `category` (`all` \| `image` \| `video`), `vendor` (string), `nativeAudioOnly` (boolean), `query` (string), `limit` (1–100) |
| `get_model_specs` | Get full public capabilities, aspect ratios, resolutions, durations, reference limits, sample credit matrix, and page URL for a model. | `modelId` *(required)* — ID or display name (e.g. `"nano-banana-2-1"`, `"kling-4-0"`, `"Seedream 5.5"`, `"Wan 3.0"`) |
| `estimate_credits` | Calculate exact credit cost, approximate USD cost range, and whether the run fits inside the 20 starter trial credits. | `modelId` *(required)*, `resolution`, `durationSeconds` (1–60), `nativeAudio` (boolean), `referenceImageCount` (0–30), `referenceVideoDuration` (0–60), `hasReferences` (boolean) |
| `list_ai_tools` | List task-focused EaseGen AI tools with descriptions and web URLs. | `mediaType` (`all` \| `image` \| `video`), `query` (string) |
| `list_viral_trends` | List ready-to-use short-video AI recreation templates with built-in reference motion, prompt, and original sound. | `query` (string) |
| `get_pricing_and_recommend` | Retrieve one-time credit packs, free-to-try signup allowance, watermark-free policy, and tailored model/tool recommendations for a goal. | `goal` (string, optional) |

## Available Resources (3 JSON Snapshots)

Read structured JSON snapshots directly via `resources/read`:

| URI | Name | MIME Type | Description |
| :--- | :--- | :--- | :--- |
| `easegen://models` | `easegen-models` | `application/json` | Complete read-only catalog of EaseGen image and video models with resolutions, durations, and starting credits. |
| `easegen://tools` | `easegen-tools` | `application/json` | Complete list of task-specific AI tools and Viral Trends templates with canonical URLs. |
| `easegen://pricing` | `easegen-pricing` | `application/json` | One-time credit packages, starter trial credits, watermark-free terms, and minimum generation costs. |

---

## Verify with `curl`

Run [`examples/verify-mcp.sh`](./examples/verify-mcp.sh), or call the endpoint directly:

### 1. List available tools

```bash
curl -s -X POST https://easegen.ai/api/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
```

### 2. Estimate credits for Kling 4.0 (1080p, 5s, native audio)

```bash
curl -s -X POST https://easegen.ai/api/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"estimate_credits","arguments":{"modelId":"kling-4-0","resolution":"1080p","durationSeconds":5,"nativeAudio":true}}}'
```

Sample response:

```json
{
  "modelId": "kling-4-0",
  "modelName": "Kling 4.0",
  "category": "video",
  "resolution": "1080p",
  "durationSeconds": 5,
  "nativeAudio": true,
  "credits": 290,
  "approximateUsdRange": {
    "minUsd": 2.42,
    "maxUsd": 4.82
  },
  "fitsInFreeSignupCredits": false,
  "freeSignupCredits": 20,
  "requiresSubscription": false,
  "url": "https://easegen.ai/model/kling-4-0"
}
```

### 3. Filter video models with native audio

```bash
curl -s -X POST https://easegen.ai/api/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"list_models","arguments":{"category":"video","nativeAudioOnly":true}}}'
```

---

## Example Prompts for AI Assistants

- *"Estimate credits for a 5-second 1080p Kling 4.0 video with native audio on EaseGen, and check whether it fits in the free signup trial."*
- *"List EaseGen video models that support native audio output, then compare their resolutions, durations, and starting credits."*
- *"I want to replace text on a product poster while keeping the background intact. Recommend the best EaseGen tool or model and show its pricing."*
- *"Show current EaseGen Viral Trends templates for TikTok photo-to-video recreation and link directly to each template."*

---

## Protocol & Access Details

| Field | Value |
| :--- | :--- |
| Registry Namespace | `ai.easegen/easegen` |
| Transport | Streamable HTTP (JSON-RPC 2.0) |
| Authentication | None (public, read-only) |
| Discovery Metadata | `GET https://easegen.ai/api/mcp` |
| Request Limit | 64 KB max JSON-RPC POST body; CORS enabled |
| Supported Protocol Versions | `2025-11-25`, `2025-06-18`, `2025-03-26`, `2024-11-05` |
| Data Freshness | Live read from active EaseGen model & pricing configuration |
| Web Free Trial | Free to try with 20 watermark-free starter credits on sign-up at [easegen.ai](https://easegen.ai/) (subscriptions & pay-as-you-go credit packs available) |

---

## Companion Repository & Links

- **Prompt Workflows & Storyboard Templates:** [easegen-ai/ai-video-prompt-workflows](https://github.com/easegen-ai/ai-video-prompt-workflows)
- **Web MCP Documentation:** [easegen.ai/mcp](https://easegen.ai/mcp)
- **Model Directory:** [easegen.ai/ai-models](https://easegen.ai/ai-models)
- **Pricing & Credit Packs:** [easegen.ai/pricing](https://easegen.ai/pricing)
- **Support:** [easegen.ai/contact](https://easegen.ai/contact) · `support@easegen.ai`

## License

Documentation and examples in this repository are released under the [MIT License](./LICENSE).
