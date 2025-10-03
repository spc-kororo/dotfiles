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

# Laravel sailのエイリアス
alias sail='[ -f sail ] && . sail || . vendor/bin/sail'
