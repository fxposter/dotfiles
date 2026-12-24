export GOPATH="$HOME/go"

if [[ $OSTYPE == darwin* ]]; then
  export EDITOR="/usr/local/bin/zed -w"
  alias ls='ls -GF'
else
  export EDITOR=vim
  alias ls='ls -F --color=auto'
fi

typeset -U path
path+=($HOME/.local/bin $GOPATH/bin /usr/local/bin $HOME/.cargo/bin)

export HISTSIZE=5000
setopt HIST_IGNORE_DUPS

# Claude writes bash-flavored commands
[[ -n $CLAUDECODE ]] && setopt NO_NOMATCH SH_WORD_SPLIT

# autoload -U select-word-style
# select-word-style bash
export WORDCHARS=''

bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line

if command -v /opt/homebrew/bin/brew &>/dev/null; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

for f in "$HOMEBREW_PREFIX/etc/profile.d/autojump.sh" \
         /usr/share/autojump/autojump.sh; do
  [[ -f $f ]] && source "$f" && break
done

for f in "$HOMEBREW_PREFIX/etc/bash_completion.d/git-prompt.sh" \
         /usr/lib/git-core/git-sh-prompt; do
  [[ -f $f ]] && source "$f" && break
done

export GIT_PS1_SHOWDIRTYSTATE="true"
export GIT_PS1_SHOWSTASHSTATE="true"
export GIT_PS1_SHOWUNTRACKEDFILES="true"
setopt PROMPT_SUBST
PROMPT='%~ %(?.%B%F{green}%?%f%b.%B%F{red}%?%f%b)'
if [[ -n $SSH_CONNECTION ]]; then
  PROMPT="%F{yellow}%m%f:$PROMPT"
fi
if typeset -f __git_ps1 >/dev/null; then
  PROMPT+='$(__git_ps1 " (%%F{green}%s%%f)")'
fi
PROMPT+=' $ '

if command -v mise &>/dev/null; then
  if [[ -o interactive && -t 0 ]]; then
    eval "$(mise activate zsh)"
  else
    eval "$(mise activate zsh --shims)"
  fi
fi

if command -v fzf &>/dev/null; then
  eval "$(fzf --zsh)"
fi

autoload -Uz compinit
compinit
_comp_options+=(globdots)
zstyle ':completion:*' menu no-select

alias tlog='tail -f log/development.log'
alias migrate='bundle exec rake db:migrate && bundle exec rake db:migrate RAILS_ENV=test'
alias rollback='bundle exec rake db:rollback && bundle exec rake db:rollback RAILS_ENV=test'
alias be='bundle exec'

alias ag='rg'

alias ga='git add'
alias gb='git branch'
alias gc='git checkout'
alias gd='git diff'
alias gci='git commit'
alias gcam='git commit -am'
alias gull='git pull'
alias gullr='git pull --rebase'
alias gm='git merge --no-ff'
alias gush='git push'
alias gs='git status; git submodule status'

alias claude='claude --allow-dangerously-skip-permissions'

ecc()    { (cd ~/Projects/empty && claude "$@"); }
epi()    { (cd ~/Projects/empty && pi "$@"); }
ecodex() { (cd ~/Projects/empty && codex "$@"); }

function diff {
  colordiff -u "$@" | less -RF
}

function serve {
  port="${1:-3000}"
  ruby -r webrick -e "s = WEBrick::HTTPServer.new(:Port => $port, :DocumentRoot => Dir.pwd); trap('INT') { s.shutdown }; s.start"
}
export RUBY_GC_MALLOC_LIMIT="67108864"
export JRUBY_OPTS="--dev"
export CODER_NO_VERSION_WARNING=true
export T3CODE_TELEMETRY_ENABLED=false
export T3CODE_OTEL_SDK_DISABLED=true
