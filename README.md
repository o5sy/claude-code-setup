# claude-code-setup

새 Mac에서 Claude Code 작업 환경을 명령 한 번으로 맞추는 저장소. 내 지침, 설정, 플러그인 마켓플레이스를 함께 담는다.

```bash
git clone https://github.com/o5sy/claude-code-setup.git ~/claude-code-setup
cd ~/claude-code-setup
./install.sh --dry-run   # 바뀔 내용 먼저 보기
./install.sh
```

## 들어 있는 것

| 경로 | 내용 | 설치 방식 |
|---|---|---|
| `home/CLAUDE.md` | 도구 연결 규칙 (Notion 배움 기록 · 백로그) | 링크 |
| `home/rules/common/` | 말투 · 작업 방식 · 개발 방식 | 링크 |
| `home/settings.base.json` | 모델 · 테마 · 플러그인 켜기/끄기 | 이 컴퓨터 설정과 합치기 |
| `home/keybindings.json` | 단축키 | 링크 |
| `.claude-plugin/marketplace.json` + `plugins/` | 내 스킬 묶음 (`osy-core`, `osy-writing`, `osy-learn`) | `claude plugin install` |
| `home/statusline.sh` + `home/ccstatusline/` | 상태줄: 모델 · 컨텍스트 포화도 · 브랜치 ([ccstatusline](https://github.com/sirmalloc/ccstatusline)) | 링크 |
| (MCP) | [Context7](https://context7.com): 최신 라이브러리 문서 조회 | `claude mcp add` |
| `install.sh` | 위 전부 + Orca 프로필 연결 | |

## 이렇게 나눈 이유

- **지침은 메모리에서 뽑았다.** Claude Code 메모리는 프로젝트 폴더마다, 컴퓨터마다 따로 쌓인다. 메모리 74개를 모아 보고, 어느 프로젝트에서나 통하는 26개만 규칙으로 올렸다. 나머지는 그 프로젝트 메모리에 그대로 둔다.
- **CLAUDE.md는 짧게, 규칙은 rules로.** 둘 다 세션을 열 때 읽히지만, rules는 주제별 파일로 나눠 고치기 쉽다. 공식 문서도 CLAUDE.md 한 장을 200줄 안으로 두기를 권한다.
- **지침은 링크, settings는 합치기.** 지침은 저장소 파일 하나를 모든 곳에서 보게 링크한다. settings에는 Orca가 기기 전용 훅을 써 넣어서, 저장소에는 기본값만 두고 설치할 때 합친다.
- **플러그인은 꼈다 뺐다 하는 부분만.** 늘 읽혀야 하는 지침 · 설정은 플러그인이 못 다룬다. 플러그인에는 필요할 때 부르는 스킬만 담는다. 무거운 외부 플러그인(ouroboros · figma)은 설치만 하고 기본으로 꺼 둔다.
- **프로젝트 규칙은 템플릿으로.** 커밋 규칙처럼 저장소마다 커밋돼야 하는 규칙은 [claude-project-template](https://github.com/o5sy/claude-project-template)에 둔다.

## 출처

- `plugins/osy-core/skills/eli5`: [DreambigOu/ELI5](https://github.com/DreambigOu/ELI5) (MIT). 라이선스 파일을 같이 둔다.

## 넣지 않는 것

비밀값, `~/.claude/plugins/cache`, 메모리, 외부 도구 원본(gstack 등), 이 Mac의 경로.
