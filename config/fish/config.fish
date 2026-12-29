## ~/.config/fish/config.fish

## Greeting (nur wenn fastfetch vorhanden)
function fish_greeting
    if type -q fastfetch
        fastfetch
    end
end

## Man pages mit bat formatieren (falls vorhanden)
if type -q bat
    set -gx MANROFFOPT "-c"
    set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
end

## Environment
if test -f ~/.fish_profile
    source ~/.fish_profile
end

# Nur existierende Verzeichnisse hinzufügen
for dir in ~/.local/bin ~/.cargo/bin
    test -d $dir; and fish_add_path $dir
end

## Funktionen
# !! und !$ (https://github.com/oh-my-fish/plugin-bang-bang)
function __history_previous_command
    switch (commandline -t)
        case "!"
            commandline -t $history[1]
            commandline -f repaint
        case "*"
            commandline -i !
    end
end

function __history_previous_command_arguments
    switch (commandline -t)
        case "!"
            commandline -t ""
            commandline -f history-token-search-backward
        case "*"
            commandline -i '$'
    end
end

if test "$fish_key_bindings" = fish_vi_key_bindings
    bind -M insert ! __history_previous_command
    bind -M insert '$' __history_previous_command_arguments
else
    bind ! __history_previous_command
    bind '$' __history_previous_command_arguments
end

# History mit Zeitstempel
function history
    builtin history --show-time='%F %T ' $argv
end

function backup --argument filename
    cp $filename $filename.bak
end

# copy DIR1 DIR2 (Verzeichnisse rekursiv kopieren)
function copy
    if test (count $argv) -eq 2; and test -d "$argv[1]"
        set from (string trim --right --chars=/ -- $argv[1])
        command cp -r $from $argv[2]
    else
        command cp $argv
    end
end

## Aliase
# ls: eza, sonst Fallback auf ls
if type -q eza
    alias ls='eza -al --color=always --group-directories-first --icons=auto'
    alias la='eza -a --color=always --group-directories-first --icons=auto'
    alias ll='eza -l --color=always --group-directories-first --icons=auto'
    alias lt='eza -aT --color=always --group-directories-first --icons=auto'
    alias l.='eza -a | grep -e "^\."'
else
    alias ls='ls -alh --color=auto --group-directories-first'
    alias la='ls -A --color=auto'
    alias ll='ls -lh --color=auto'
    alias l.='ls -d .* --color=auto'
end

# Allgemein
alias tarnow='tar -acf '
alias untar='tar -zxvf '
alias wget='wget -c '
alias psmem='ps auxf | sort -nr -k 4'
alias psmem10='ps auxf | sort -nr -k 4 | head -10'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias tb='nc termbin.com 9999'
alias jctl='journalctl -p 3 -xb'

source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish

## SSH-Agent
if status is-interactive; and not set -q SSH_AUTH_SOCK
    mkdir -p -m 700 ~/.ssh
    set -gx SSH_AUTH_SOCK ~/.ssh/agent.sock

    ssh-add -l >/dev/null 2>&1
    if test $status -eq 2 # kein Agent erreichbar
        rm -f $SSH_AUTH_SOCK
        ssh-agent -a $SSH_AUTH_SOCK >/dev/null
    end
end
