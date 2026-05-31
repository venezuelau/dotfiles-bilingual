#!/usr/bin/env bash
# install.sh — symlink dotfiles into the right places.
#
# Re-run is safe: by default the script refuses to overwrite. Pass --force
# to back up existing files (.bak suffix) and replace.

set -euo pipefail

force=0
for arg in "$@"; do
  case "$arg" in
    --force) force=1 ;;
    -h|--help) echo "usage: ./install.sh [--force]"; exit 0 ;;
    *) echo "unknown arg: $arg" >&2; exit 2 ;;
  esac
done

repo="$(cd "$(dirname "$0")" && pwd)"

link() {
  local src="$1"
  local dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    if [ "$force" -eq 0 ]; then
      echo "skip: $dst (use --force)"
      return 0
    fi
    if [ ! -L "$dst" ] && [ -f "$dst" ]; then
      mv "$dst" "$dst.bak"
      echo "backup: $dst -> $dst.bak"
    else
      rm -f "$dst"
    fi
  fi
  ln -s "$src" "$dst"
  echo "link:   $dst"
}

link "$repo/git/gitconfig" "$HOME/.gitconfig"
link "$repo/vim/vimrc" "$HOME/.vimrc"

cat <<EOF

done.

To use the bash and zsh bits, source them from your rc files:
  echo 'source $repo/bash/aliases.sh' >> ~/.bashrc
  echo 'source $repo/zsh/zshrc'        >> ~/.zshrc

If you don't already have ~/.gitconfig.local, create it with:
  [user]
    name = Your Name
    email = you@example.com
EOF
