#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# ---- Aliases ----
alias grep='grep --color=auto'
alias update='yay -Syu && flatpak update'
alias logout-gnome='gnome-session-quit --logout'
alias vim='nvim'
alias ls='ls --color=auto'
alias grep='grep --color=auto'

PS1='[\u@\h \W]\$ '

# ---- Prompt ----
eval "$(starship init bash)"
eval "$(fzf --bash)"
eval "$(zoxide init bash)"
