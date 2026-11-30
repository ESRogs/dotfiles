# PATH for every zsh, including the non-interactive shells that run commands
# such as `ssh host tmux ls`, which read neither zprofile nor zshrc. This only
# adds directories, without running anything, since every zsh reads it.
# zprofile sets up the rest of Homebrew's environment for login shells.
() {
    local prefix
    for prefix in /opt/homebrew /usr/local; do
        if [[ -x "$prefix/bin/brew" ]]; then
            path=("$prefix/bin" "$prefix/sbin" $path)
            break
        fi
    done
    path=("$HOME/.local/bin" $path)
}

# Keep only the first copy of each entry
typeset -U path
