# seungyeon-marketplace

AI 커리어 캠프에서 쌓은 작업 방식을 Claude Code 플러그인으로 모아 둔 마켓플레이스.

## 설치

```
/plugin marketplace add <github-user>/seungyeon-marketplace
/plugin install camp-engineer@seungyeon-marketplace
```

## 플러그인

| 플러그인 | 스킬 |
|---|---|
| camp-engineer | status-board, feature-commit, orchestrator |

## 구조

```
.claude-plugin/marketplace.json   # 플러그인 목록
plugins/<플러그인>/.claude-plugin/plugin.json
plugins/<플러그인>/skills/<스킬>/SKILL.md
```

새 자산은 `plugins/` 아래 플러그인(페르소나)을 만들고 `skills/`에 능력을 추가한 뒤 marketplace.json에 등록한다.
