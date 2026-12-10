# .bashrc

# ---- Global Definitions ----
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# ---- Environment ----
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# ---- Extra Config Files ----
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

# ---- Aliases ----
alias grep='grep --color=auto'
alias update='sudo dnf upgrade --refresh && flatpak update'
alias logout-gnome='gnome-session-quit --logout'
alias vim='nvim'

# eza (falls back to ls if eza is not installed)
if command -v eza > /dev/null; then
    alias ls='eza --icons --git'
    alias ls-a='eza --all --icons --git'
    alias ls-l='eza --all --long --icons --git'
else
    alias ls='ls --color=auto'
    alias ls-a='ls -A --color=auto'
    alias ls-l='ls -Al --color=auto'
fi

# ---- Prompt ----
if command -v starship > /dev/null; then
    eval "$(starship init bash)"
else
    PS1='[\u@\h \W]\$ '
fi

# ---- fzf key bindings and fuzzy completion ----
if command -v fzf > /dev/null; then
    eval "$(fzf --bash)"
fi
