autoload -U compinit && compinit
autoload -U bashcompinit && bashcompinit
# TODO: update from bash completion: https://unix.stackexchange.com/a/592261

# cd to dev directories
cdd() { cd "${HOME}/dev/$1" ; }
_cdd_completions() {
    if [ "${#COMP_WORDS[@]}" != "2" ]; then return; fi
    local dirs=$(find "${HOME}/dev" -mindepth 1 -maxdepth 1 -type d -exec basename {} \;)
    COMPREPLY=($(compgen -W "$dirs" "${COMP_WORDS[1]}" ));
}
complete -F _cdd_completions cdd

# print macbook battery health information
battery() {
    local cycles=$(system_profiler SPPowerDataType | grep "Cycle Count" | awk '{print $3}')
    local condition=$(system_profiler SPPowerDataType | grep "Condition" | awk '{print $2}')
    local capacity=$(system_profiler SPPowerDataType | grep "Maximum Capacity" | awk '{print $3}')
    echo -e "Cycle Count:       $cycles\nCondition:         $condition\nMaximum Capacity:  $capacity"
}

[ -x "/opt/homebrew/bin/brew" ] && eval "$(/opt/homebrew/bin/brew shellenv)"
[ -x "$(command -v starship)" ] && eval "$(starship init zsh)"
[ -x "$(command -v mise)" ] && eval "$(mise activate zsh)"
[ -x "$(command -v fnm)" ] && eval "$(fnm env --use-on-cd --shell zsh)"
[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"
[ -f "$HOME/.orbstack/shell/init.zsh" ] && source "$HOME/.orbstack/shell/init.zsh"

alias ls="ls --color=auto"
alias ll="ls -lahF"
alias grep="grep --color"
alias vim="nvim"
# alias mr="mise run"
