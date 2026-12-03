#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
alias update='yay -Syu && flatpak update'

alias ls='eza --icons --git'
alias ls-a='eza --all --icons --git'
alias ls-l='eza --all --long --icons --git'
alias logout-gnome='gnome-session-quit --logout'

eval "$(starship init bash)"
# Set up fzf key bindings and fuzzy completion
eval "$(fzf --bash)"
