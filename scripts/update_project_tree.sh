#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"

DEPTH="${1:-3}"
OUT="Docs/project_tree.md"

# Исключения: сборки, IDE, мусор, дубликаты
EXCLUDE='.build|.git|.DS_Store|xcuserdata|DerivedData|build|Pods|Carthage|iterm|Untitled.swift|*.save'

if command -v tree >/dev/null 2>&1; then
  # tree v2.x: --charset utf-8 гарантирует UTF-8-символы (├──, └──)
  LC_ALL=en_US.UTF-8 tree -L "$DEPTH" -a --charset utf-8 -I "$EXCLUDE" > "$OUT"
else
  # Fallback без tree: find + prune (исключения — вручную)
  {
    echo "."
    find . -maxdepth "$DEPTH" \
      \( -name '.git' -o -name '.build' -o -name '.DS_Store' \
         -o -name 'xcuserdata' -o -name 'DerivedData' -o -name 'build' \
         -o -name 'Pods' -o -name 'Carthage' -o -name 'iterm' \
         -o -name 'Untitled.swift' -o -name '*.save' \) -prune \
      -o -print | sed 's|^\./||' | sed '1d'
  } > "$OUT"
fi

# НЕ коммитим автоматически — коммит отдельным шагом:
#   git add "$OUT"
#   git commit -m "docs(tree): regenerate project_tree.md"
#
# Если автокоммит нужен, раскомментируйте (сообщение — ASCII, чтобы не зависеть от локали):
# git add "$OUT"
# git commit -m "docs(tree): regenerate project_tree.md (depth=${DEPTH})" || true

echo "Generated $OUT (depth=${DEPTH})"
