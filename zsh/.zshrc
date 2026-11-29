# Enable Powerlevel10k instant prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(git
    fzf-tab
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Link .aliases to Zshrc
[ -f ~/.aliases ] && source ~/.aliases

# Force termnial switch to EN layout
if command -v fcitx5-remote &>/dev/null; then
    fcitx5-remote -s keyboard-us 2>/dev/null
fi

zstyle ':fzf-tab:*' fzf-flags \
    '--height=50%' \
    '--layout=reverse' \
    '--border=none' \
    '--info=inline' \
    '--color=fg:-1,bg:-1,hl:cyan,fg+:white,bg+:#2a2a2a,hl+:cyan' \
    '--color=prompt:cyan,pointer:cyan,marker:yellow'

# Preview git subcommands (man page)
zstyle ':fzf-tab:complete:git:*' fzf-preview \
    'git help $word 2>/dev/null | head -30'

# Preview files when cd
zstyle ':fzf-tab:complete:cd:*' fzf-preview \
    'ls --color=always $realpath 2>/dev/null'

# Turn on preview panel
zstyle ':fzf-tab:*' fzf-preview-window 'right:40%'

# Using Tab to choose items
zstyle ':fzf-tab:*' fzf-bindings 'tab:down'

# Run all useful script in arch
export PATH="$HOME/.config/scripts:$PATH"

# connect mpd host to /tmp/mpd_socket
export MPD_HOST="/tmp/mpd_socket"


# Added by Antigravity CLI installer
export PATH="/home/tqv/.local/bin:$PATH"
