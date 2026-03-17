#!/usr/bin/env bash
set -euo pipefail
MODEL="${SOLVER_MODEL:-openai/gpt-4.1}"
echo "Evaluating swtbench with $MODEL..." >&2
PYTHONPATH=. harbor run \
  --dataset swtbench-verified@1.0 \
  --agent-import-path agent.terminus_2:Terminus2 \
  --model "$MODEL" \
  --n-concurrent 1
