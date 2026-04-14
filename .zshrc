if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Path to Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"

# Powerlevel10k theme
ZSH_THEME="powerlevel10k/powerlevel10k"

# Plugins
plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
    sudo
    dnf
)

source $ZSH/oh-my-zsh.sh

# Powerlevel10k config
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# PATH for local pip binaries
export PATH="$HOME/.local/bin:$PATH"

export HISTFILE="$HOME/.cache/zsh/history"
export HISTSIZE=100000
export SAVEHIST=100000

#Movement
bindkey "\e[1;5C" forward-word
bindkey "\e[1;5D" backward-word

#Deletion
bindkey "\e[3;5~" kill-word
bindkey "^H" backward-kill-word

#Custom aliases
alias c=/usr/bin/code
alias r=/usr/bin/ranger
alias n=/usr/sbin/nethogs
alias b=/usr/bin/btop
alias v="nvim"
alias p="python"
alias gdb="gdb -q"
alias ab="cd ~/archivebox && ~/.venvs/archivebox/bin/archivebox"
alias lives="live-server --browser=helium"


# To customize prompt, run `p10k configure` or edit ~/dotfiles/.p10k.zsh.
[[ ! -f ~/dotfiles/.p10k.zsh ]] || source ~/dotfiles/.p10k.zsh

# zoxide init
eval "$(zoxide init zsh --cmd cd)"

export ZSH_COMPDUMP="$HOME/.cache/zsh/zcompdump"
