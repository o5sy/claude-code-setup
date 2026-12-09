#!/bin/sh
# Claude Code 상태줄: ccstatusline으로 그리고, Orca 안이면 Orca에도 같은 값을 넘긴다.
# Orca는 statusLine이 사용자 것이면 덮어쓰지 않는다. 대신 사용량(rate_limits)을 못 받으니 여기서 넘겨 준다.

payload=$(cat)

orca="$HOME/.orca/agent-hooks/claude-statusline.sh"
if [ -n "${ORCA_PANE_KEY-}${ORCA_AGENT_PANE-}" ] && [ -x "$orca" ]; then
  printf '%s' "$payload" | /bin/sh "$orca" >/dev/null 2>&1 &
fi

# 1M 컨텍스트 모델을 200k로 잘못 보고 100%로 표시하는 것을 막는다
export CCSTATUSLINE_CONTEXT_SIZE_FALLBACK="${CCSTATUSLINE_CONTEXT_SIZE_FALLBACK:-1000000}"

if command -v ccstatusline >/dev/null 2>&1; then
  printf '%s' "$payload" | ccstatusline
else
  printf '%s' "$payload" | npx -y ccstatusline@2.2.34
fi
