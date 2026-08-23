gh() {
  if [[ -z "${OP_ENVIRONMENT_ID:-}" ]]; then
    print -u2 "Set OP_ENVIRONMENT_ID in untracked local configuration"
    return 64
  fi

  op run --environment "$OP_ENVIRONMENT_ID" -- /bin/zsh -c '
    exec env -i \
      HOME="$HOME" \
      PATH="/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin" \
      TMPDIR="${TMPDIR:-/tmp}" \
      TERM="${TERM:-dumb}" \
      LANG="${LANG:-en_US.UTF-8}" \
      GH_TOKEN="$GH_PERSONAL_ACCESS_TOKEN" \
      /opt/homebrew/bin/gh "$@"
  ' gh "$@"
}
