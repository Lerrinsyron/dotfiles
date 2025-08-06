if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

fpath+=${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions/src
autoload -U compinit && compinit

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git zsh-autosuggestions zsh-syntax-highlighting web-search)

# ----- Keybindings -----

#Movement
bindkey "\e[1;5C" forward-word
bindkey "\e[1;5D" backward-word

#Deletion
bindkey "\e[3;5~" kill-word
bindkey "^H" backward-kill-word

#Custom aliases
alias b=/usr/bin/bpytop
alias c=/usr/bin/code
alias d=/usr/bin/dict
alias r=/usr/bin/ranger
alias t=/usr/bin/trans
alias n=/usr/sbin/nethogs
alias v="nvim"
alias p="python"

#System Path
export PATH=/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/var/lib/snapd/snap/bin:/opt/node-v20.10.0-linux-x64/bin:/opt/flutter/bin:/opt/Discord:/opt/android-studio/bin:/usr/pgsql-16/bin:$PATH
export RANGER_LOAD_DEFAULT_RC=FALSE
export QT_QPA_PLATFORM=wayland
export MOZ_ENABLE_WAYLAND=1
export ZSH="$HOME/.oh-my-zsh"

source $ZSH/oh-my-zsh.sh