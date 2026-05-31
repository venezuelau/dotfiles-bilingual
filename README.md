# dotfiles-bilingual

My personal dotfiles, structured around the everyday reality of writing code in English and prose in Spanish on the same machine.

Light, opinionated, no plugin manager.

## What's here

```
bash/aliases.sh   — shared aliases (loaded by both bash and zsh)
zsh/zshrc         — zsh settings, completion, prompt
git/gitconfig     — git config + bilingual aliases (rama, estado, cambiar...)
vim/vimrc         — vim config with es+en spell, accent shortcuts
install.sh        — symlinks files into ~
```

## Install

```bash
git clone https://github.com/venezuelau/dotfiles-bilingual ~/dotfiles-bilingual
cd ~/dotfiles-bilingual
./install.sh
```

The installer never overwrites existing files. Pass `--force` to back them up to `.bak` first.

## Bilingual conveniences

- `git rama`, `git estado`, `git cambiar`, `git historia` — Spanish git aliases that mirror `branch`, `status`, `checkout`, `log`.
- `use-es` / `use-en` shell functions — toggle the active locale without restarting.
- `sort-es` — wrap `sort` with Spanish locale so accented chars sort correctly.
- `grep-noaccent` — search ignoring accents (`café` matches `cafe`).

## What this isn't

- Not a framework. No plugin manager, no theme system. Read each file before sourcing.
- Not exhaustive. This is what I personally use; obvious omissions (no docker aliases, no kubernetes) are intentional.

## License

MIT
