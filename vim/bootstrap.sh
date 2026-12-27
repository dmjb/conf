#!/bin/sh
# Links the vimrc, then installs vim-plug and the plugins. Safe to re-run.

set -eu

dir=$(cd "$(dirname "$0")" && pwd)

command -v ag >/dev/null || echo "warning: ag not found, it is needed for file search" >&2

curl -fsSLo "$HOME/.vim/autoload/plug.vim" --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

# Replace an existing symlink, but keep a copy of a real file
if [ -e "$HOME/.vimrc" ] && [ ! -L "$HOME/.vimrc" ]; then
    backup="$HOME/.vimrc.backup.$(date +%Y%m%d%H%M%S)"
    mv "$HOME/.vimrc" "$backup"
    echo "existing .vimrc moved to $backup"
fi
ln -sf "$dir/vimrc" "$HOME/.vimrc"

# -u implies compatible mode, -N turns that off again
vim -N -E -s -u "$HOME/.vimrc" +'PlugInstall --sync' +qall
