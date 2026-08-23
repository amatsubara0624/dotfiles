#!/bin/zsh

set -eu

repo_dir="${0:A:h}"
timestamp="$(date '+%Y%m%d-%H%M%S')"
backup_root="$HOME/.dotfiles-backup/$timestamp"
backup_created=false

typeset -a mappings
mappings=(
  "home/.zprofile" "$HOME/.zprofile"
  "home/.zshrc" "$HOME/.zshrc"
  "home/.config/gh/config.yml" "$HOME/.config/gh/config.yml"
  "home/.codex/AGENTS.md" "$HOME/.codex/AGENTS.md"
  "home/.claude/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
  "home/Library/Application Support/Code/User/settings.json" "$HOME/Library/Application Support/Code/User/settings.json"
  "home/Library/Application Support/Cursor/User/settings.json" "$HOME/Library/Application Support/Cursor/User/settings.json"
)

chmod 600 "$repo_dir/home/.config/gh/config.yml"

for (( i = 1; i <= ${#mappings}; i += 2 )); do
  src="$repo_dir/${mappings[i]}"
  dst="${mappings[i + 1]}"

  if [[ -L "$dst" ]] && [[ "$(readlink "$dst")" == "$src" ]]; then
    print "skip: $dst"
    continue
  fi

  if [[ -e "$dst" || -L "$dst" ]]; then
    relative="${dst#$HOME/}"
    backup_path="$backup_root/$relative"
    mkdir -p "${backup_path:h}"
    mv "$dst" "$backup_path"
    backup_created=true
    print "backup: $dst -> $backup_path"
  fi

  mkdir -p "${dst:h}"
  ln -s "$src" "$dst"
  print "link: $dst -> $src"
done

if [[ "$backup_created" == true ]]; then
  print "backup root: $backup_root"
fi
