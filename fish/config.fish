source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

# aliases
alias home="cd /home/hyunrain/"
alias spring-initializr="$HOME/programming/java/spring-initializr-tui/app/build/install/spring-initializr/bin/spring-initializr"
alias tower="cd $HOME/programming/c/tower/"
alias clock="cd $HOME/programming/c/clock-cli"
alias gcm="git commit -m"

oh-my-posh init fish --config /home/hyunrain/programming/dotfiles/ohmyposh/.mytheme.omp.json | source

