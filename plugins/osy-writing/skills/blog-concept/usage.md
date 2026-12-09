# Claude Code에서 블로그 편집 스킬 사용하는 방법

## 1. 사전 준비

### Claude Code 설치
```bash
npm install -g @anthropic-ai/claude-code
```

### 폴더 구조 세팅
```
my-blog/
├── skills/
│   └── blog-concept/
│       └── SKILL.md        ← 오늘 만든 스킬 파일
├── drafts/
│   └── flexbox-정리.md     ← 편집할 초안
└── published/
```

---

## 2. 기본 사용법

```bash
# 블로그 폴더로 이동
cd my-blog

# Claude Code 실행
claude
```

Claude Code가 실행되면 자연어로 요청하면 돼요.

---

## 3. 프롬프트 예시

### 편집 평가 요청
```
skills/blog-concept/SKILL.md를 읽고
drafts/flexbox-정리.md를 체크리스트 기준으로 평가해줘.
Fail/Partial 항목만 골라서 구체적인 개선 제안 해줘.
```

### 특정 항목 개선 요청
```
SKILL.md의 3번 멘탈 모델 기준으로
이 섹션에 비유를 추가한 버전으로 다시 써줘: [섹션 내용 붙여넣기]
```

### 초안 전체 편집 요청
```
SKILL.md를 읽고 drafts/flexbox-정리.md 전체를 편집해줘.
수정본은 drafts/flexbox-정리-v2.md로 저장해줘.
```

### 발행 가능 여부 최종 확인
```
SKILL.md 기준으로 drafts/flexbox-정리.md가
지금 발행 가능한 수준인지 판단해줘.
부족한 부분이 있다면 우선순위 순으로 알려줘.
```

---

## 4. 팁

- 프롬프트에 **SKILL.md 경로를 항상 명시**해야 Claude Code가 기준을 읽고 작업해요.
- 한 번에 전체 편집보다 **섹션 단위로 요청**하는 게 결과가 더 좋아요.
- 수정본은 항상 **새 파일명으로 저장**하게 하면 원본이 보존돼요.