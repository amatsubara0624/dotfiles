# dotfiles

macOSの個人設定を、再現可能かつ秘密情報を含めずに管理するためのリポジトリです。

## 管理対象

- Zsh: `.zprofile`, `.zshrc`
- GitHub CLI: `~/.config/gh/config.yml`（認証情報を除く）
- Codex: グローバル `~/.codex/AGENTS.md`
- Claude Code: グローバル `~/.claude/CLAUDE.md`
- VS Code / Cursor: ユーザー設定と拡張機能一覧
- Homebrew: トップレベルのformula/caskを記載した `Brewfile`

## 管理しないもの

以下は端末固有の状態、履歴、秘密情報、または別リポジトリに正本があるため対象外です。

- `~/.codex/config.toml`
- `~/.codex/memories/`
- `~/.codex/rules/`
- `~/.codex/skills/`
- GitHub CLIの認証情報、トークン、通常の `.env` ファイル
- iTerm2、Raycastなどのアプリ内部状態

自作Codex Skillの正本は別の `agent-skills` リポジトリで管理します。

## セットアップ

macOSとGitが必要です。パッケージを導入する場合はHomebrewも用意してください。`install.sh` がリンクするファイルは、上の「管理対象」とスクリプトの `mappings` で確認できます。

```zsh
git clone https://github.com/amatsubara0624/dotfiles.git
cd dotfiles
./install.sh
brew bundle --file ./Brewfile
./scripts/install-extensions.sh
```

`install.sh` は既存ファイルを `~/.dotfiles-backup/<timestamp>/` に退避してから、正本へのシンボリックリンクを作ります。同じリンクが存在する場合は何もしません。

## 秘密情報

GitHub CLIのトークンはリポジトリに保存しません。`.zshrc` の `gh` 関数が
1Password Developer Environmentの `GH_PERSONAL_ACCESS_TOKEN` を実行時だけ
`GH_TOKEN` に割り当てます。利用には1Password CLIとデスクトップ連携が必要です。

Developer Environmentの識別子は公開リポジトリへ保存せず、未追跡のローカル設定で
`OP_ENVIRONMENT_ID` に設定してください。Developer EnvironmentはGitHub専用にし、
GitHubトークン以外の秘密を入れないでください。ラッパーは`gh`へ渡す環境変数を
`HOME`、`PATH`、`TMPDIR`、`TERM`、`LANG`、`GH_TOKEN`に限定します。

## 検証

```zsh
./scripts/check.sh
```

## ライセンス

このリポジトリの独自の設定、スクリプト、文章は [MIT License](LICENSE) で提供します。Homebrewで導入するツールやエディタ拡張には、各配布元の利用条件が適用されます。
