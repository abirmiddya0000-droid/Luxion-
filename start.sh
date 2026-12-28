
#!/bin/bash
set -e

ARGS=(
  --model /models/model.gguf
  --host 0.0.0.0
  --port "${PORT:-10000}"
  --ctx-size 512
  --threads 1
  --batch-size 32
  --ubatch-size 32
  --parallel 1
)

if [ -n "$API_KEY" ]; then
  ARGS+=(--api-key "$API_KEY")
fi

exec llama-server "${ARGS[@]}"
