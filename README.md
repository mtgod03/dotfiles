# dotfiles

[mise](https://mise.jdx.dev) の [dotfiles 管理機能](https://mise.jdx.dev/dotfiles.html)を用いた Mac, Windows, WSL に対応する dotfiles

## 環境構築

1. Git をインストールする（WSL では最初からインストール済み）

   ```sh
   # Mac の場合
   xcode-select --install
   ```

   ```pwsh
   # Windows の場合
   winget install --id Git.Git
   ```

2. mise をインストールする

   ```sh
   # Mac, WSL の場合
   # PATH の永続化は dotfiles 内で行っているので export が必要なのは最初のみ
   curl https://mise.run | sh
   export PATH="$HOME/.local/bin:$PATH"
   ```

   ```pwsh
   # Windows の場合
   # PATH は自動で追加される
   irm https://mise.run/powershell | iex
   ```

3. `mise bootstrap` を実行する

   dotfiles の適用対象を `config.local.toml` で選択する構成にしているため、この段階では dotfiles は展開されない。

   ```sh
   mise bootstrap --from mtgod03/dotfiles --from-dir ~/.dotfiles --config-dir mise/.config/mise
   ```

   参考：[Bootstrap from a repository | mise-en-place](https://mise.jdx.dev/bootstrap/from-repository.html#global-config-elsewhere)

4. `config.local.toml` を作成する

   ```sh
   # group は必要なものを選択する
   cat > ~/.config/mise/config.local.toml << EOF
   [bootstrap]
   dotfile_groups = ["claude-code", "git", "homebrew", "npm", "sheldon", "uv", "vim", "zsh"]
   EOF
   ```

5. `mise dot apply` を実行する

   ```sh
   mise dot apply
   ```

## 関連ドキュメント

OS 固有の手順などは [Wiki](https://github.com/mtgod03/dotfiles/wiki) を参照。
