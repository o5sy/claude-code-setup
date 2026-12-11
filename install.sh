#!/usr/bin/env bash
# claude-code-setup 설치 (macOS 전용)
#
#   ./install.sh            설치
#   ./install.sh --dry-run  바꿀 내용만 보여 주고 아무것도 안 바꿈
#
# 하는 일
#   1. 지침(CLAUDE.md · rules/common · keybindings)을 저장소 파일로 링크
#   2. settings는 저장소 기본값을 이 컴퓨터 값과 합쳐서 새로 씀 (Orca 훅 같은 기기 전용 값은 남김)
#   3. Orca 프로필이 있으면 ~/.claude를 가리키게 링크
#   4. 마켓플레이스 등록, 플러그인 설치
#   5. Orca가 있으면 orchestration 스킬 설치
# 바꾸기 전 원래 파일은 ~/.claude/backup-<시각>/에 옮겨 둔다.

set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
BACKUP="$CLAUDE_DIR/backup-$(date +%Y%m%d-%H%M%S)"
ORCA_BIN="/Applications/Orca.app/Contents/Resources/bin/orca"
DRY=0
[ "${1:-}" = "--dry-run" ] && DRY=1

say()  { printf '• %s\n' "$*"; }
run()  { if [ "$DRY" = 1 ]; then printf '  (dry-run) %s\n' "$*"; else "$@"; fi; }

backup() { # 링크가 아닌 진짜 파일 · 폴더만 백업으로 옮긴다
  local target="$1"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    run mkdir -p "$BACKUP"
    run mv "$target" "$BACKUP/$(echo "${target#$HOME/}" | tr '/' '_')"
    say "백업: $target"
  fi
}

link() { # link <저장소 쪽 원본> <링크 놓을 자리>
  local src="$1" dst="$2"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then return; fi
  backup "$dst"
  [ -L "$dst" ] && run rm "$dst"
  run mkdir -p "$(dirname "$dst")"
  run ln -s "$src" "$dst"
  say "링크: $dst -> $src"
}

# 0. 확인
[ "$(uname)" = "Darwin" ] || { echo "macOS에서만 돌아가요."; exit 1; }
for cmd in claude jq git; do
  command -v "$cmd" >/dev/null || { echo "$cmd 가 없어요. 먼저 설치해 주세요."; exit 1; }
done

# 1. 지침 링크
say "지침 링크"
link "$REPO/home/CLAUDE.md"        "$CLAUDE_DIR/CLAUDE.md"
link "$REPO/home/rules/common"     "$CLAUDE_DIR/rules/common"
link "$REPO/home/keybindings.json" "$CLAUDE_DIR/keybindings.json"

# 2. settings 합치기: 이 컴퓨터 값 위에 저장소 기본값을 덮는다
say "settings 합치기"
SETTINGS="$CLAUDE_DIR/settings.json"
[ -L "$SETTINGS" ] && SETTINGS="$(readlink "$SETTINGS")"
if [ -f "$SETTINGS" ]; then
  if [ "$DRY" = 1 ]; then
    say "(dry-run) 합친 결과와 지금 파일의 차이:"
    diff <(jq -S . "$SETTINGS") <(jq -S -s '.[0] * .[1]' "$SETTINGS" "$REPO/home/settings.base.json") || true
  else
    run mkdir -p "$BACKUP"
    cp "$SETTINGS" "$BACKUP/settings.json"
    jq -s '.[0] * .[1]' "$SETTINGS" "$REPO/home/settings.base.json" > "$SETTINGS.tmp"
    mv "$SETTINGS.tmp" "$SETTINGS"
  fi
else
  run cp "$REPO/home/settings.base.json" "$SETTINGS"
fi

# 3. Orca 프로필: 프로필마다 ~/.claude 쪽을 보게 한다
for home in "$HOME/Library/Application Support/orca/claude-profiles"/*/home; do
  [ -d "$home" ] || continue
  say "Orca 프로필 링크: $(basename "$(dirname "$home")")"
  link "$CLAUDE_DIR/CLAUDE.md"        "$home/CLAUDE.md"
  link "$CLAUDE_DIR/rules"            "$home/rules"
  link "$CLAUDE_DIR/keybindings.json" "$home/keybindings.json"
  link "$CLAUDE_DIR/settings.json"    "$home/settings.json"
done

# 4. 마켓플레이스와 플러그인
say "플러그인"
run claude plugin marketplace add o5sy/claude-code-setup || say "마켓플레이스가 이미 있거나 등록에 실패했어요. 계속 진행해요."
for p in osy-core osy-writing osy-learn; do
  run claude plugin install "$p@osy" --scope user || say "$p 설치 실패. /plugin 화면에서 확인해 주세요."
done
# 플러그인으로 옮긴 스킬의 예전 사본은 백업으로 치운다 (같은 스킬이 두 번 뜨지 않게)
for s in eli5 blog-concept blog-deep-dive; do
  backup "$CLAUDE_DIR/skills/$s"
done

# 5. Orca orchestration 스킬
if [ -x "$ORCA_BIN" ]; then
  say "Orca 스킬"
  run "$ORCA_BIN" skills install --skill orchestration --skill orca-cli
fi

# 6. 상태줄: ccstatusline (컨텍스트 포화도). settings의 statusLine이 home/statusline.sh를 부른다
say "상태줄 (ccstatusline)"
if command -v npm >/dev/null; then
  command -v ccstatusline >/dev/null || run npm install -g ccstatusline@2.2.34
else
  say "npm이 없어서 ccstatusline을 못 깔았어요. 상태줄은 npx로 대신 돌아가요."
fi
link "$REPO/home/statusline.sh"            "$CLAUDE_DIR/statusline.sh"
link "$REPO/home/ccstatusline/settings.json" "$HOME/.config/ccstatusline/settings.json"

# 7. MCP: Context7 (최신 라이브러리 문서). 터미널용 설정과 Orca 프로필마다 따로 등록한다
add_context7() { # add_context7 [설정 폴더]
  if [ -n "${1:-}" ]; then export CLAUDE_CONFIG_DIR="$1"; else unset CLAUDE_CONFIG_DIR; fi
  if claude mcp get context7 >/dev/null 2>&1; then return; fi
  run claude mcp add --transport http context7 https://mcp.context7.com/mcp -s user
  say "Context7 등록: ${1:-터미널}"
}
say "MCP (Context7)"
add_context7 ""
for home in "$HOME/Library/Application Support/orca/claude-profiles"/*/home; do
  [ -d "$home" ] && add_context7 "$home"
done
unset CLAUDE_CONFIG_DIR

say "끝. 새 Claude Code 세션부터 적용돼요."
[ -d "$BACKUP" ] && say "원래 파일: $BACKUP"
exit 0
