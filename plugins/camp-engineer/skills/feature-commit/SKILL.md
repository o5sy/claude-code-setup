---
name: feature-commit
description: 기능 하나를 끝낼 때 작업 브랜치에 기능 단위로 커밋하고 기능 목록 문서를 갱신한다. 롤백은 revert로만 한다.
---

# 기능 단위 커밋

1. 새 기능은 개인 작업 브랜치에만 커밋한다. main 직행은 긴급 패치만.
2. 커밋 하나 = 기능 하나. 타입은 영어, 제목은 한국어 (`feat(analytics): Amplitude 연결`).
3. 기능 목록 문서(예: `docs/features-<이름>.md`)를 갱신하고 `docs:` 커밋으로 따로 남긴다.
4. 되돌릴 때는 `git revert`만 쓴다. reset·force push로 기록을 지우지 않는다.
5. main 반영(PR)은 사용자가 정할 때 한다.
