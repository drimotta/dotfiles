#!/usr/bin/env bash
# Shared helper invoked by global git hooks to incrementally refresh ctx-builder's
# external index whenever operations land on the main branch.
#
# Runs asynchronously so git operations never block on AST parsing or Ollama,
# skips repositories that have not been indexed yet, and never fails a git command.
set -uo pipefail

REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null || true)
if [[ -z "$REPO_ROOT" ]]; then
  exit 0
fi

BRANCH=$(git symbolic-ref --short HEAD 2>/dev/null || true)
if [[ "$BRANCH" != "main" ]]; then
  exit 0
fi

CTX_BIN=$(command -v ctx-builder 2>/dev/null || true)
if [[ -z "$CTX_BIN" ]]; then
  for candidate in "$HOME/.bin/ctx-builder" "$HOME/Workspace/ctx-builder/src/bin/ctx-builder"; do
    if [[ -x "$candidate" ]]; then
      CTX_BIN="$candidate"
      break
    fi
  done
fi
if [[ -z "$CTX_BIN" ]]; then
  exit 0
fi

# Only refresh repositories that are already indexed so unrelated repos are left alone.
if ! "$CTX_BIN" status --repo "$REPO_ROOT" 2>/dev/null | grep -q "indexed ("; then
  exit 0
fi

# Detach the incremental refresh so git commit/merge/rebase/checkout returns immediately.
nohup "$CTX_BIN" index --repo "$REPO_ROOT" >/dev/null 2>&1 </dev/null &
exit 0
