#!/bin/zsh

set -eu

repo_dir="${0:A:h:h}"

/bin/zsh -n "$repo_dir/home/.zprofile" "$repo_dir/home/.zshrc"
/usr/bin/ruby -e 'require "json"; JSON.parse(File.read(ARGV.fetch(0)))' \
  "$repo_dir/home/Library/Application Support/Cursor/User/settings.json"
/usr/bin/ruby -e 'require "yaml"; YAML.load_file(ARGV.fetch(0))' \
  "$repo_dir/home/.config/gh/config.yml"
LC_ALL=C sort -cu "$repo_dir/packages/vscode-extensions.txt"
LC_ALL=C sort -cu "$repo_dir/packages/cursor-extensions.txt"

secret_pattern='(AKIA|ASIA)[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9_]{20,}|github_pat_[A-Za-z0-9_]{20,}|ops_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9_-]{20,}|xox[baprs]-[A-Za-z0-9-]{10,}|-----BEGIN (RSA |EC |OPENSSH |DSA )?PRIVATE KEY-----|https?://[^/@[:space:]]+:[^/@[:space:]]+@'
personal_pattern='[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}|(^|[[:space:]"`])/(Users|home)/[A-Za-z0-9._-]+|op run --environment[[:space:]]+[A-Za-z0-9]{16,}'

if git -C "$repo_dir" grep -I -qE "$secret_pattern" -- .; then
  print -u2 "secret-like value detected"
  exit 1
fi

if git -C "$repo_dir" grep -I -qE "$personal_pattern" -- .; then
  print -u2 "personal or machine-specific value detected"
  exit 1
fi

git -C "$repo_dir" diff --check
print "checks passed"
