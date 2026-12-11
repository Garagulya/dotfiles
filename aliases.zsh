# Loaded by Oh My Zsh from $ZSH_CUSTOM (= $DOTFILES).
# Oh My Zsh already gives ll / la / l (ls variants) and the git plugin's aliases.
# Local-only aliases go in ~/.zshrc.local.

# Shell
alias reload='exec zsh'
alias path='echo $PATH | tr ":" "\n"'
alias flushdns='sudo dscacheutil -flushcache && sudo killall -HUP mDNSResponder'
alias brewup='brew update && brew upgrade && brew cleanup'

# Folders
alias dotfiles='cd $DOTFILES'
