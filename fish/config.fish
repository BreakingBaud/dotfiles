# Sean's fish Config

if status is-interactive
    set -U fish_greeting
    # source ("/etc/profiles/per-user/smg/bin/starship" init fish --print-full-init | psub)
    # function fish_prompt
    #     set_color brmagenta
    #     printf '%s' $PWD (fish_git_prompt) ' $ '
    # end
end

# Functions needed for !! and !$ https://github.com/oh-my-fish/plugin-bang-bang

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

if [ "$fish_key_bindings" = fish_vi_key_bindings ]

    bind -Minsert ! __history_previous_command
    bind -Minsert '$' __history_previous_command_arguments
else
    bind ! __history_previous_command
    bind '$' __history_previous_command_arguments
end

# Replace classic tools with modern alternatives

alias list 'eza -al --color=always --group-directories-first --icons' # preferred listing
alias la 'eza -a --color=always --group-directories-first --icons' # all files and dirs
alias ll 'eza -l --color=always --group-directories-first --icons' # long format
alias lt 'eza -aT --color=always --group-directories-first --icons' # tree listing
alias l. 'eza -ald --color=always --group-directories-first --icons .*' # show only dotfiles

alias cat 'bat --style header --style snip --style changes --style header'

alias obsidian '~/.config/niri/obsidian_force.sh'

alias hhome 'sudo -E hx /etc/nixos/home.nix'
alias hconfig 'sudo -E hx /etc/nixos/configuration.nix'
alias hflake 'sudo -E hx /etc/nixos/flake.nix'
alias nbuild 'sudo nixos-rebuild switch'
alias nflake 'sudo nixos-rebuild switch --flake /etc/nixos#nixos'
alias nclean 'nix-env --delete-generations old'
alias hlanguage 'sudo -E hx /etc/nixos/languages.toml'
alias nupdate 'cd /etc/nixos/ && sudo nix flake update && sudo nixos-rebuild switch && cd'

alias .. 'cd ..'
alias ... 'cd ../..'
alias .... 'cd ../../..'
alias ..... 'cd ../../../..'
alias ...... 'cd ../../../../..'
alias dir 'dir --color=auto'
alias gitpkg 'pacman -Q | grep -i "\-git" | wc -l' # List amount of -git packages
alias grep 'ugrep --color=auto'
alias egrep 'ugrep -E --color=auto'
alias fgrep 'ugrep -F --color=auto'
alias grubup 'sudo update-grub'
alias hw 'hwinfo --short' # Hardware Info
alias ip 'ip -color'
alias psmem 'ps auxf | sort -nr -k 4'
alias psmem10 'ps auxf | sort -nr -k 4 | head -10'
alias tarnow 'tar -acf '
alias untar 'tar -zxvf '
alias vdir 'vdir --color=auto'
alias wget 'wget -c '
