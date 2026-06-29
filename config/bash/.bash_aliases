# TODO: zshの導入に向けて、プロファイルをどういう風に管理するか考える必要がある
# test -f ~/.aliases && . ~/.aliases

# lsのカラーサポートを有効にし、便利なエイリアスも追加する
if [ -x /usr/bin/dircolors ]; then
    (test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)") || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias dir='dir --color=auto'
    alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# よく使うエイリアスの定義
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# TODO: 長時間かかるコマンドを実行する際に、通知音を仕込む
# 使用例：sleep 10; alert
# alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Laravel sailのエイリアス
alias sail='[ -f sail ] && . sail || . vendor/bin/sail'
