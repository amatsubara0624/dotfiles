#!/bin/zsh

set -eu

repo_dir="${0:A:h:h}"

install_extensions() {
  local cli="$1"
  local manifest="$2"
  local label="$3"

  if [[ ! -x "$cli" ]]; then
    print -u2 "skip: $label CLI not found: $cli"
    return
  fi

  while IFS= read -r extension; do
    [[ -z "$extension" || "$extension" == \#* ]] && continue
    "$cli" --install-extension "$extension"
  done < "$manifest"
}

install_extensions \
  "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" \
  "$repo_dir/packages/vscode-extensions.txt" \
  "VS Code"

install_extensions \
  "/Applications/Cursor.app/Contents/Resources/app/bin/cursor" \
  "$repo_dir/packages/cursor-extensions.txt" \
  "Cursor"
