# coreutil overrides
alias cp="/usr/bin/cp -v"
alias mv="/usr/bin/mv -v"
alias rm="/usr/bin/rm -Iv"
alias cat="/usr/bin/bat"
alias man="/usr/bin/batman"

# ls
alias ls="/usr/bin/eza --group-directories-first"
alias l1="ls -1"
alias l.="ls -d .*"
alias ll="ls -l"
alias lz="ls -lZ"

# grep
alias grep="/usr/bin/ug"
alias egrep="grep -E"
alias fgrep="grep -F"
alias xzgrep="grep -z"
alias xzegrep="grep -zE"
alias xzfgrep="grep -zF"

# abbreviatations for trash-cli
alias del="/usr/bin/trash-put"
alias undel="/usr/bin/trash-restore"

# fetch aliases
alias bazzfetch="/usr/bin/fastfetch --color (/usr/libexec/bazzite-bling-fastfetch) -c /usr/share/ublue-os/bazzite/fastfetch.jsonc"
alias jankfetch="/usr/bin/fastfetch -c /usr/share/ublue-os/jankzite/jankfetch.jsonc"
