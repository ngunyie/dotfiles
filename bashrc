# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=999999
HISTFILESIZE=999999
export HISTCONTROL=$HISTCONTROL${HISTCONTROL+,}ignoredups
export PROMPT_COMMAND="history -a; history -c; history -r; ${PROMPT_COMMAND}"


# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
#[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    #alias grep='grep --color=auto'
    #alias fgrep='fgrep --color=auto'
    #alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
#alias ll='ls -l'
#alias la='ls -A'
#alias l='ls -CF'
alias kjv='kjv -W'
alias fd='fdfind'
# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

f() {
  find . -iname "*$1*"
}

pcopy() {
cat $1 | 'clip.exe'
}

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# Universal archive extraction function
extract () {
    if [ -f "$1" ] ; then
        case "$1" in
            *.tar.bz2|*.tbz2) tar xvjf "$1"    ;;
            *.tar.gz|*.tgz)   tar xvzf "$1"    ;;
            *.tar.xz|*.txz)   tar xvJf "$1"    ;;
            *.tar.zst)        tar --zstd -xvf "$1" ;;
            *.tar)            tar xvf "$1"     ;;
            *.bz2)            bunzip2 "$1"     ;;
            *.rar)            unrar x "$1"     ;;
            *.gz)             gunzip "$1"      ;;
            *.zip|*.jar)      unzip "$1"       ;;
            *.Z)              uncompress "$1"  ;;
            *.7z)             7z x "$1"        ;;
            *.xz)             unxz "$1"        ;;
            *.zst)            unzstd "$1"      ;;
            *)                echo "'$1' cannot be extracted via extract()" >&2 ;;
        esac
    else
        echo "'$1' is not a valid file" >&2
    fi
}


export PATH="$PATH:$HOME/.local/bin"

eval "$(zoxide init bash)"
alias pbcopy='clip.exe'
alias pbpaste='powershell.exe -Command "Get-Clipboard"'
alias reload='source ~/.bashrc'
alias hst="history | sort -uk2 | sort -nr | cut -c 8- | fzf | tr -d '\n' | pbcopy"
alias fastcopy='pcopy $(fzf)'
alias code="DONT_PROMPT_WSL_INSTALL=1 code"

echo -e '\e[?1000l'

set -o vi

# Start Emacs as a background daemon once (pays Spacemacs's startup
# cost a single time), then connect instantly with emacsclient.
#
emacs-start-daemon() {
    if ! pgrep -f "emacs --daemon" >/dev/null 2>&1; then
        emacs --daemon
    fi
}

# 'e'  -> open file(s) in a GUI frame via the daemon (fast)
# 'et' -> open file(s) in the current terminal via the daemon (fastest)
alias e='emacs-start-daemon; emacsclient -c -n'
alias et='emacs-start-daemon; emacsclient -t'
alias mp4='yt-dlp -f "bv*[ext=mp4]+ba[ext=m4a]/b[ext=mp4]" --js-runtimes deno'   

alias inline="powershell.exe -Command 'Get-Clipboard' | tr -d '\r' | tr '\n' ' ' | clip.exe"
alias caps="powershell.exe -NoProfile -Command '(Get-Clipboard).ToUpper()' | clip.exe"

clearance() {
    # 1. Generate and format the text payload
    local message
    message=$(printf 'Check your clearance at the Regional Delegation.\nTransmission of %s' "$1")

    # 2. Print the formatted message directly to the terminal screen
    printf '%s\n' "$message"

    # 3. Handle Clipboard Routing based on Environment
    if command -v putclip &> /dev/null; then
        # Best Cygwin approach: Using the native cygutils tool
        printf '%s' "$message" | putclip
    elif [[ -e /dev/clipboard ]]; then
        # Backup Cygwin approach: Piping text into the device file
        printf '%s' "$message" | cat > /dev/clipboard
    elif command -v clip.exe &> /dev/null; then
        # WSL execution environment
        printf '%s' "$message" | clip.exe
    elif command -v clip &> /dev/null; then
        # Standard Windows fallback path compatibility
        printf '%s' "$message" | clip
    else
        echo "Warning: No supported system clipboard tool found." >&2
    fi
}

bind -f ~/.inputrc

