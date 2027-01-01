# Path to your oh-my-zsh installation.
export ZSH=~/.oh-my-zsh

# Set name of the theme to load. Optionally, if you set this to "random"
# it'll load a random theme each time that oh-my-zsh is loaded.
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
ZSH_THEME="thesharp-shortened"

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case
# sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# The optional three formats: "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
HIST_STAMPS="yyyy-mm-dd"

# Would you like to use another custom folder than $ZSH/custom?
ZSH_CUSTOM=~/dotfiles/zsh

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(sudo colored-man-pages)

source $ZSH/oh-my-zsh.sh

# User configuration

if [[ `uname` == "Darwin" ]] ; then
	alias ls="ls -G"
	alias top="top -s1 -o cpu -R -F"
	alias tor-ssh='ssh -o ProxyCommand="nc -X 4 -x localhost:9150 %h %p"'
	alias osxlock="/System/Library/CoreServices/Menu\ Extras/User.menu/Contents/Resources/CGSession -suspend"
	alias git="hub"
	alias vim="nvim"
	alias ag="rg"
	alias codex="$HOME/.codex/hooks/codex-peon/codex-peon.sh launch"

	export PATH=/opt/homebrew/sbin:/opt/homebrew/bin:$HOME/dotfiles/bin:/opt/homebrew/share/npm/bin:$HOME/.rvm/bin:$PATH
	export PYENV_ROOT="$HOME/.pyenv"
	export PATH="$PYENV_ROOT/shims:$PATH"
	export GOPATH=$HOME/Projects/go
	export PATH=$PATH:$GOPATH/bin

	# https://github.com/hvac/hvac/issues/1192#issuecomment-2394475346
	export no_proxy="*"
	# https://www.reddit.com/r/ansible/comments/1nx7zdd/ansiblepython_fork_issue_reoccurring_since_macos/
	export OS_ACTIVITY_MODE=disable

	export VAULT_SKIP_VERIFY=true
	export VAULT_CLI_LOGIN_METHOD=token

	# homebrew
	if [ -d /opt/homebrew/share/zsh-completions ] ; then
		fpath=(/opt/homebrew/share/zsh-completions $fpath)
	fi
	export HOMEBREW_NO_AUTO_UPDATE=1

	# pyenv (https://github.com/yyuu/pyenv) stuff
	# --no-rehash: run `pyenv rehash` manually after installing a Python version
	# or a package that adds an entry point. virtualenvwrapper is lazy-loaded:
	# stubs until the first mkvirtualenv/workon call (the pyenv-virtualenvwrapper
	# plugin re-ran its init hooks on every shell, ~140 ms).
	if which pyenv > /dev/null; then
		eval "$(pyenv init --no-rehash -)"
		vv_bin="$(pyenv prefix 2>/dev/null)/bin"
		export VIRTUALENVWRAPPER_PYTHON="$vv_bin/python"
		export VIRTUALENVWRAPPER_VIRTUALENV="$vv_bin/virtualenv"
		export VIRTUALENVWRAPPER_VIRTUALENV_CLONE="$vv_bin/virtualenv-clone"
		export VIRTUALENVWRAPPER_SCRIPT="$vv_bin/virtualenvwrapper.sh"
		[[ -f "$vv_bin/virtualenvwrapper_lazy.sh" ]] && source "$vv_bin/virtualenvwrapper_lazy.sh"
	fi

	# fzf / ag
	export FZF_DEFAULT_COMMAND='rg --files --vimgrep'

	# sops
	export SOPS_AGE_KEY_FILE=$HOME/.config/sops/age/keys.txt

	# completions cached to files instead of `source <(cmd completion zsh)`,
	# which execs the binary on every shell. Generated on first shell; after
	# upgrading a tool, refresh with: rm ~/.cache/zsh/*-completion.zsh
	zsh_comp_cache=~/.cache/zsh
	[[ -d $zsh_comp_cache ]] || mkdir -p $zsh_comp_cache
	for tool in sops argocd ; do
		comp=$zsh_comp_cache/$tool-completion.zsh
		[[ -f $comp ]] || $tool completion zsh > $comp
		[[ -f $comp ]] && source $comp
	done
fi

alias scp="noglob scp"
alias clickhouse-client="docker run -it clickhouse/clickhouse-server:23.8.4 clickhouse-client"
alias kg="kubectl get"
alias kd="kubectl describe"
alias ka="kubectl apply"
alias kc="kubectx"
alias kn="kubens"
alias weechat="docker run -it -e TZ=$(realpath /etc/localtime | rev | cut -d "/" -f1,2 | rev) -e UID=$(id -u) -e GID=$(id -g) -v $HOME/.config/weechat:/home/user/.config/weechat -v $HOME/Downloads/weechat:/downloads weechat/weechat:latest-alpine-slim"
alias cmr="glab mr create -f -w"

export VIRTUAL_ENV_DISABLE_PROMPT=1

export EDITOR=nvim
export PAGER=less
export HISTCONTROL=ignoredups
export LSCOLORS=ExGxFxDxCxHxHxCbCeEbEb
export LS_COLORS="di=1;34:ln=1;36:so=1;35:pi=1;33:ex=1;32:bd=1;37:cd=1;37:su=1;32;41:sg=1;32;44:tw=1;34;41:ow=1;34;41"
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /opt/homebrew/bin/mc mc

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
source /opt/homebrew/opt/zsh-fast-syntax-highlighting/share/zsh-fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh

enq() {
	echo -n "$1" | base64
}

dnq() {
	echo -n "$1" | base64 --decode
}

envoy-logs() {
  local view=compact

  case "${1:-}" in
    compact|detailed|errors|json)
      view="$1"
      shift
      ;;
  esac

  stern \
    -n envoy-gateway-system \
    '.' \
    -c '^envoy$' \
    --only-log-lines \
    -o raw \
    "$@" |
    jq -RrC --unbuffered --arg view "$view" '
      fromjson?
      | select(type == "object" and .response_code != null)
      | . as $r
      | ($r.response_code | tonumber) as $code
      | select($view != "errors" or $code >= 400)
      | (if $code >= 500 then "\u001b[1;31m"
         elif $code >= 400 then "\u001b[31m"
         elif $code >= 300 then "\u001b[33m"
         else "\u001b[32m" end) as $color
      | ($r[":authority"] // "-") as $host
      | ($r["x-envoy-origin-path"] // "/") as $path
      | if $view == "json" then $r
        elif $view == "detailed" then
          "\($r.start_time // "-") \($color)\($code)\u001b[0m \($r.method // "-") \($host)\($path) \($r.duration // "-")ms from=\($r["x-forwarded-for"] // $r.downstream_remote_address // "-") [\($r.response_code_details // "-")]"
        else
          "\($color)\($code)\u001b[0m \($r.method // "-") \($host)\($path) \($r.duration // "-")ms [\($r.response_code_details // "-")]"
        end
    '
}
# ttoast: toast commands that finish in a window you are not looking at,
# once they have run at least 5 seconds. Message: command, window, elapsed
# time (same formatting as the prompt), plus rc on failure. Inside tmux only.
_ttoast_cmd=""
_ttoast_t0=""
_ttoast_preexec() {
  _ttoast_cmd=${1%% *}
  _ttoast_t0=$(print -P %D{%s%3.})
}
_ttoast_precmd() {
  local rc=$? cmd=$_ttoast_cmd
  [[ -z $cmd || -z $TMUX_PANE ]] && return 0
  [[ -x $HOME/dotfiles/bin/ttoast ]] || return 0
  local where active wname
  where=$(tmux display-message -p -t "$TMUX_PANE" \
    '#{window_active} #{window_name}' 2>/dev/null)
  active=${where%% *}
  wname=${where#* }
  [[ $active == 1 ]] && return 0   # you are already looking at that window
  local now d_ms d_s s m h dur
  now=$(($(print -P %D{%s%6.}) / 1000))
  d_ms=$(($now - _ttoast_t0))
  d_s=$((d_ms / 1000))
  (( d_s < 5 )) && return 0        # too fast to be worth a toast
  s=$((d_s % 60))
  m=$(((d_s / 60) % 60))
  h=$((d_s / 3600))
  if   (( h > 0 )); then dur=${h}h${m}m
  elif (( m > 0 )); then dur=${m}m${s}s
  else dur=${s}s
  fi
  local type=ok msg="$cmd · $wname · $dur"
  (( rc != 0 )) && { type=err; msg="$cmd · rc=$rc · $wname · $dur"; }
  "$HOME/dotfiles/bin/ttoast" -t "$type" "$msg"
}
add-zsh-hook preexec _ttoast_preexec
add-zsh-hook precmd _ttoast_precmd

ddl-claude() {
  case ${1:-} in
    shell|stop|rebuild|update|backup|restore|secret|setup) command ddl-claude "$@" ;;
    *) tmux-agents run claude ddl-claude "$@" ;;
  esac
}
