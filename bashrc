# To the extent possible under law, the author(s) have dedicated all
# copyright and related and neighboring rights to this software to the
# public domain worldwide. This software is distributed without any warranty.
# You should have received a copy of the CC0 Public Domain Dedication along
# with this software.
# If not, see <http://creativecommons.org/publicdomain/zero/1.0/>.

# base-files version 4.3-3

# ~/.bashrc: executed by bash(1) for interactive shells.

# The latest version as installed by the Cygwin Setup program can
# always be found at /etc/defaults/etc/skel/.bashrc

# Modifying /etc/skel/.bashrc directly will prevent
# setup from updating it.

# The copy in your home directory (~/.bashrc) is yours, please
# feel free to customise it to create a shell
# environment to your liking.  If you feel a change
# would be benificial to all, please feel free to send
# a patch to the cygwin mailing list.

# User dependent .bashrc file

# If not running interactively, don't do anything
[[ "$-" != *i* ]] && return

# Shell Options
#
# See man bash for more options...
#
# Don't wait for job termination notification
# set -o notify
#
# Don't use ^D to exit
# set -o ignoreeof
#
# Use case-insensitive filename globbing
shopt -s nocaseglob
#
# Make bash append rather than overwrite the history on disk
shopt -s histappend
#
# When changing directory small typos can be ignored by bash
# for example, cd /vr/lgo/apaache would find /var/log/apache
shopt -s cdspell
shopt -s autocd
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'
# Programmable completion enhancements are enabled via
# /etc/profile.d/bash_completion.sh when the package bash_completetion
# is installed.  Any completions you add in ~/.bash_completion are
# sourced last.

# History Options
#
#  Don't put duplicate lines in the history.
export HISTFILESIZE=30000000
export HISTSIZE=10000000
export HISTCONTROL=$HISTCONTROL${HISTCONTROL+,}ignoredups
#
# Ignore some controlling instructions
# HISTIGNORE is a colon-delimited list of patterns which should be excluded.
# The '&' is a special pattern which suppresses duplicate entries.
export HISTIGNORE=$'[ \t]*:&:[fb]g:exit'
export HISTIGNORE=$'[ \t]*:&:[fb]g:exit:ls' # Ignore the ls command as well
#
# Whenever displaying the prompt, write the previous line to disk
# export PROMPT_COMMAND="history -a"
# Save multi-line commands as a single history entry
shopt -s cmdhist

# Instantly append each command to history and pull in changes from other sessions
PROMPT_COMMAND="history -a; history -n; $PROMPT_COMMAND"

#
# export PROMPT_COMMAND="history -a; history -c; history -r; ${PROMPT_COMMAND}"
# Aliases
#
# Some people use a different file for aliases
# if [ -f "${HOME}/.bash_aliases" ]; then
#   source "${HOME}/.bash_aliases"
# fi
#
# Some example alias instructions
# If these are enabled they will be used instead of any instructions
# they may mask.  For example, alias rm='rm -i' will mask the rm
# application.  To override the alias instruction use a \ before, ie
# \rm will call the real rm not the alias.
#
# Interactive operation...
# alias rm='rm -i'
# alias cp='cp -i'
# alias mv='mv -i'
#
# Default to human readable figures
# alias df='df -h'
# alias du='du -h'
#
# Misc :)
# alias less='less -r'                          # raw control characters
# alias whence='type -a'                        # where, of a sort
# alias grep='grep --color'                     # show differences in colour
# alias egrep='egrep --color=auto'              # show differences in colour
# alias fgrep='fgrep --color=auto'              # show differences in colour
#
# Some shortcuts for different directory listings
alias ls='ls -hF --color=tty'                 # classify files in colour
alias reload='source ~/.bashrc'

# alias dir='ls --color=auto --format=vertical'
# alias vdir='ls --color=auto --format=long'
# alias ll='ls -l'                              # long list
# alias la='ls -A'                              # all but . and ..
# alias l='ls -CF'                              #

# Umask
#
# /etc/profile sets 022, removing write perms to group + others.
# Set a more restrictive umask: i.e. no exec perms for others:
# umask 027
# Paranoid: neither group nor others have any perms:
# umask 077

# Functions
#
# Some people use a different file for functions
# if [ -f "${HOME}/.bash_functions" ]; then
#   source "${HOME}/.bash_functions"
# fi
#
# Some example functions:
#
# a) function settitle
# settitle ()
# {
#   echo -ne "\e]2;$@\a\e]1;$@\a";
# }
#
# b) function cd_func
# This function defines a 'cd' replacement function capable of keeping,
# displaying and accessing history of visited directories, up to 10 entries.
# To use it, uncomment it, source this file and try 'cd --'.
# acd_func 1.0.5, 10-nov-2004
# Petar Marinov, http:/geocities.com/h2428, this is public domain
# cd_func ()
# {
#   local x2 the_new_dir adir index
#   local -i cnt
#
#   if [[ $1 ==  "--" ]]; then
#     dirs -v
#     return 0
#   fi
#
#   the_new_dir=$1
#   [[ -z $1 ]] && the_new_dir=$HOME
#
#   if [[ ${the_new_dir:0:1} == '-' ]]; then
#     #
#     # Extract dir N from dirs
#     index=${the_new_dir:1}
#     [[ -z $index ]] && index=1
#     adir=$(dirs +$index)
#     [[ -z $adir ]] && return 1
#     the_new_dir=$adir
#   fi
#
#   #
#   # '~' has to be substituted by ${HOME}
#   [[ ${the_new_dir:0:1} == '~' ]] && the_new_dir="${HOME}${the_new_dir:1}"
#
#   #
#   pushd "${the_new_dir}" > /dev/null
#   [[ $? -ne 0 ]] && return 1
#   the_new_dir=$(pwd)
#
#   #
#   # Trim down everything beyond 11th entry
#   popd -n +11 2>/dev/null 1>/dev/null
#
#   #
#   # Remove any other occurence of this dir, skipping the top of the stack
#   for ((cnt=1; cnt <= 10; cnt++)); do
#     x2=$(dirs +${cnt} 2>/dev/null)
#     [[ $? -ne 0 ]] && return 0
#     [[ ${x2:0:1} == '~' ]] && x2="${HOME}${x2:1}"
#     if [[ "${x2}" == "${the_new_dir}" ]]; then
#       popd -n +$cnt 2>/dev/null 1>/dev/null
#       cnt=cnt-1
#     fi
#   done
#
#   return 0
# }
#
# alias cd=cd_func
#

if [ -e /dev/clipboard ]; then
  alias pbcopy='cat >/dev/clipboard'
  alias pbpaste='cat /dev/clipboard'
fi

#
#
alias print-doc="soffice.com --pt 'Canon G3010 series (Copy 1)'"
alias ffmpeg64="ffmpeg -hide_banner" 
alias kjv="kjv -W"
alias hst="history | sort -uk2 | sort -nr | cut -c 8- | fzf | tr -d '\n' | pbcopy"
alias v='find . -name ".git" -prune -o -type f -print | fzf -i | pbcopy'
alias sxiv='ImageViewer'

eval $(/usr/bin/ssh-pageant -r -a "/tmp/.ssh-pageant-$USERNAME")


cdc()
{
    cb=$(cat /dev/clipboard)
    test -n "$cb" || { echo "Cannot 'cd': Windows clipboard is empty"; return 0; }
    cd "$cb"
}

gvim() {
    local GVIM_EXE="/cygdrive/c/Users/ngunyi/AppData/Local/Programs/Vim/gvim.exe"
    if [ -z "$1" ]; then
        ("$GVIM_EXE" &)
    else
        ("$GVIM_EXE" "$(cygpath -am "$1")" &)
    fi
}

# nvim() {
#    TARGET=$(cygpath -w "$1")   
#    winpty /cygdrive/c/Program\ Files/Neovim/bin/nvim.exe "$TARGET" 
# } 

nvim() {
    if [ $# -eq 0 ]; then
        "/cygdrive/c/Program Files/Neovim/bin/nvim.exe"
    else
        # Translates Cygwin paths to Windows format before opening
        "/cygdrive/c/Program Files/Neovim/bin/nvim.exe" $(cygpath -w "$@")
    fi
}

mpvnet () {
   TARGET=$(cygpath -aw "$1")   
   (/cygdrive/c/Users/ngunyi/AppData/Local/Programs/mpv.net/mpvnet.exe --append-play  "$TARGET" &)

}


 
vlc() {
   TARGET=$(cygpath -aw "$1")   
   (/cygdrive/c/Program\ Files/VideoLAN/VLC/vlc.exe --one-instance --playlist-enqueue "$TARGET" &)
}

f() {
  /usr/bin/find . -type f -iname "*$1*"
}

pcopy() {
cat $1 | pbcopy 
}

export EDITOR='vim'
export VISUAL='vim'

service_label() {
    date -d "`basename $(pwd)`" +"%a, %b %d, %Y" >> text.txt
}

fastcopy(){
pcopy $(find -type f | fzf)
}

eval $(/usr/bin/ssh-pageant -r -a "/tmp/.ssh-pageant-$USERNAME")

export NODEJS_HOME=/opt/nodejs/current
function npm() { cmd /c $(cygpath -w $NODEJS_HOME/npm.cmd) "$@"; }
export -f npm
function npx() { cmd /c $(cygpath -w $NODEJS_HOME/npx.cmd) "$@"; }
export -f npx

export PATH="/home/ngunyi/bin:/home/ngunyi/.local/bin:/home/ngunyi/.zeranoe/mingw-w64/x86_64/bin:$PATH:$NODEJS_HOME"

export PKG_CONFIG_PATH="/home/ngunyi/.zeranoe/mingw-w64/x86_64/x86_64-w64-mingw32/lib/pkgconfig"

bind "set completion-ignore-case on" 

eval "$(zoxide init bash)"

echo -e '\e[?1000l'
set -o vi

# --- EMACS DAEMON HELPERS (added by speedup-emacs-cygwin.sh) ---
# Start Emacs as a background daemon once (pays Spacemacs's startup
# cost a single time), then connect instantly with emacsclient.
emacs-start-daemon() {
    if ! pgrep -f "emacs --daemon" >/dev/null 2>&1; then
        emacs --daemon
    fi
}

# 'e'  -> open file(s) in a GUI frame via the daemon (fast)
# 'et' -> open file(s) in the current terminal via the daemon (fastest)
alias e='emacs-start-daemon; emacsclient -c -n'
alias et='emacs-start-daemon; emacsclient -t'

# Fix for broken bash-completion _split_longopt error
if declare -F _comp__split_longopt >/dev/null; then
    _split_longopt() { _comp__split_longopt "$@"; }
fi

alias inline="getclip | tr -d '\r' | tr '\n' ' ' | putclip"
alias caps="getclip | tr '[:lower:]' '[:upper:]' | putclip"
alias mkdir='mkdir -pv'
alias mp3='yt-dlp -x --embed-thumbnail --audio-format mp3 --js-runtimes deno --cookies-from-browser firefox'
alias mp4='yt-dlp -f "bv*[ext=mp4]+ba[ext=m4a]/b[ext=mp4]" --js-runtimes deno'   

# alias ls='eza -a --icons'
alias ll='eza -l --icons'
alias la='eza -la --icons'
alias wincmd='cmd /k cd /d "$(cygpath -w "$PWD")"'

mpv() {
    local args=()
    for arg in "$@"; do
        if [[ "$arg" == -* ]]; then
            args+=("$arg")
        else
            # -m outputs mixed Windows paths with forward slashes (e.g. C:/Users/...)
            args+=("$(cygpath -am "$arg")")
        fi
    done
    
    command mpv.com "${args[@]}"
}
alias mpv.com='mpv'

pdf2png() {
  if [ -z "$1" ]; then
    echo "Error: Please provide a PDF file name."
    echo "Usage: pdf2png filename.pdf [dpi]"
    return 1
  fi

  local pdf_path="$1"
  local dpi="${2:-300}"  # Default to 300 DPI if not specified

  # Extract the filename without path and extension
  local filename
  filename=$(basename "$pdf_path")
  local basename="${filename%.*}"

  echo "Converting '$pdf_path' to '${basename}-page-*.png' at ${dpi} DPI..."

  gs -dNOPAUSE -dBATCH -sDEVICE=png16m -r"$dpi" \
     -sOutputFile="./${basename}-page-%03d.png" \
     "$pdf_path"
}

remove_spaces() {
    cat /dev/clipboard | tr -d ' \t\n\r' > /dev/clipboard
}

# Wrapper for native Windows ffmpeg builds: converts Cygwin paths (including
# symlinks) into real Windows paths before calling the .exe
FFMPEG_WIN_DIR="/cygdrive/d/ffmpeg-nonfree"

_winbin() {
    local exe="$1"; shift
    local args=() a dir base

    for a in "$@"; do
        if [[ $a == -* ]]; then
            # option flag, leave untouched
            args+=("$a")
        elif [[ -e $a ]]; then
            # existing file/dir: resolve symlinks, then convert to Windows path
            args+=("$(cygpath -aw "$(readlink -f "$a")")")
        elif [[ $a == */* && -d $(dirname "$a") ]]; then
            # output file that doesn't exist yet: resolve its directory
            dir=$(readlink -f "$(dirname "$a")")
            base=$(basename "$a")
            args+=("$(cygpath -aw "$dir")\\$base")
        else
            # filter strings, codec names, URLs, pipe:, bare output names, etc.
            args+=("$a")
        fi
    done

    "$exe" "${args[@]}"
}

ffmpegp()  { _winbin "$FFMPEG_WIN_DIR/ffmpeg.exe"  "$@"; }
ffprobep() { _winbin "$FFMPEG_WIN_DIR/ffprobe.exe" "$@"; }
ffplayp()  { _winbin "$FFMPEG_WIN_DIR/ffplay.exe"  "$@"; }


export FZF_DEFAULT_COMMAND='find -L . -mindepth 1 -maxdepth 4 -not -path "*/.*"'

export PATH="$HOME/.deno/bin:$PATH"

bind -f ~/.inputrc

