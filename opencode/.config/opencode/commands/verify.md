---
description: Run project linters, typecheckers, pre-commit hooks, and tests for the current changes
---

Detect and run the verification toolchain configured in this project (for example `pre-commit`, `ruff`/`ty`/`pytest` via `uv`, `golangci-lint`/`go test`, `terraform fmt`/`validate`/`tflint`, `stylua`, or `Makefile` check targets).

Focus scope (if provided):
$ARGUMENTS

Report any failures concisely with root causes. Do not modify unrelated files.
