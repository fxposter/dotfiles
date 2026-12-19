export LANG=en_US.UTF-8
export LC_CTYPE=en_US.UTF-8
export GOPATH=$HOME/go
export PATH=/opt/homebrew/opt/scala@2.12/bin:$HOME/bin:/usr/local/bin:/usr/local/sbin:/opt/homebrew/bin:/opt/homebrew/sbin:$PATH:$HOME/go/bin:/usr/X11/bin:/usr/local/share/dotnet
export EDITOR="zed -w"
# export JAVA_HOME=/Library/Java/Home
export ANDROID_HOME=/usr/local/opt/android-sdk
export HISTCONTROL=ignoredups:erasedups
export HISTSIZE=5000
shopt -s histappend

source "$HOME/.bash/ruby"
source "$HOME/.bash/git"
source "$HOME/.bash/completion"
source "$HOME/.bash/aliases"
source "$HOME/.bash/prompt"
source "$HOME/.bash/colors"
source "$HOME/.bash/diff"
source "$HOME/.bash/docker"
[[ -f "$HOME/.bashrc_local" ]] && source "$HOME/.bashrc_local"

[[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"

export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES

eval "$(fzf --bash)"

. "$HOME/.local/bin/env"

eval "$(mise activate bash)"
