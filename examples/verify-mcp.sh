#!/usr/bin/env bash
set -euo pipefail

ENDPOINT="https://easegen.ai/api/mcp"

echo "1) Discovery metadata (GET):"
curl -sS "$ENDPOINT"
echo -e "\n"

echo "2) tools/list:"
curl -sS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
echo -e "\n"

echo "3) estimate_credits (kling-4-0, 1080p, 5s, nativeAudio=true):"
curl -sS -X POST "$ENDPOINT" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/call","params":{"name":"estimate_credits","arguments":{"modelId":"kling-4-0","resolution":"1080p","durationSeconds":5,"nativeAudio":true}}}'
echo ""
