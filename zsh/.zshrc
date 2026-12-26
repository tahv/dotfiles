# create directories
[ -d "$XDG_STATE_HOME/zsh" ] || mkdir -p "$XDG_STATE_HOME/zsh"
[ -d "$XDG_CACHE_HOME/zsh" ] || mkdir -p "$XDG_CACHE_HOME/zsh"
[ -d "$XDG_CACHE_HOME/python" ] || mkdir -p "$XDG_CACHE_HOME/python"

bindkey -e                      # emacs keymap
bindkey "\e[1;5C" forward-word  # ctrl + right
bindkey "\e[1;5D" backward-word # ctrl + left

# shell
setopt NOBEEP
setopt NUMERIC_GLOB_SORT  # file10 > file9 > file1

# history
HISTFILE="$XDG_CACHE_HOME/zsh/history"
HISTSIZE=1000000
SAVEHIST=1000000
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS

# editor
export EDITOR="nvim"
export VISUAL="nvim"
bindkey -e

# completion
autoload -Uz compinit && compinit -d "$XDG_CACHE_HOME/zsh/zcompdump-$ZSH_VERSION"
autoload -Uz bashcompinit && bashcompinit
zstyle :compinstall filename "$XDG_CONFIG_HOME/zsh/.zshrc"
zstyle ':completion:*' cache-path "$XDG_CACHE_HOME"/zsh/zcompcache
zstyle ':completion:*' menu select                             # open with tab
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za=z}'         # case insensitive
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS} ma=0\;33 # colorize menu
# zstyle ':completion:*' special-dirs true                       # show . and ..
# zstyle ':completion:*' file-list true                          # more detailed list
# zstyle ':completion:*' squeeze-slashes false                   # allow /*/ expansion

# paths
# https://wiki.archlinux.org/title/XDG_Base_Directory#Partial
export PATH="$HOME/.local/bin:$PATH"
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"
export RUFF_CACHE_DIR="$XDG_CACHE_HOME/ruff"
export PYTHON_HISTORY="$XDG_CACHE_HOME/python/history"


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

# cd to dev directories
cdd() { cd "${HOME}/dev/$1" ; }
_cdd_completions() {
    if [ "${#COMP_WORDS[@]}" != "2" ]; then return; fi
    local dirs=$(find "${HOME}/dev" -mindepth 1 -maxdepth 1 -type d -exec basename {} \;)
    COMPREPLY=($(compgen -W "$dirs" "${COMP_WORDS[1]}" ));
}
complete -F _cdd_completions cdd # TODO: https://unix.stackexchange.com/a/592261

# print macbook battery health information
battery() {
    local cycles=$(system_profiler SPPowerDataType | grep "Cycle Count" | awk '{print $3}')
    local condition=$(system_profiler SPPowerDataType | grep "Condition" | awk '{print $2}')
    local capacity=$(system_profiler SPPowerDataType | grep "Maximum Capacity" | awk '{print $3}')
    echo -e "Cycle Count:       $cycles\nCondition:         $condition\nMaximum Capacity:  $capacity"
}
