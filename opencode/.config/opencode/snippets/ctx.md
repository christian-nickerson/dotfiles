---
aliases:
  - git-ctx
description: Inject current repository branch, status, and recent diff summary
---

<append>
## Repository Context
- Branch: !`git branch --show-current`
- Status:
!`git status --short`
- Recent commits:
!`git log --oneline -5`
</append>
