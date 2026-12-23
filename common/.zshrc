# Cache starship's init script; regenerate only when the binary is newer.
_starship_init="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/starship-init.zsh"
[[ $_starship_init -nt $commands[starship] ]] || starship init zsh --print-full-init > "$_starship_init"
source "$_starship_init"
unset _starship_init

source ~/.config/zsh/exports.zsh
source ~/.config/zsh/options.zsh
source ~/.config/zsh/history.zsh
source ~/.config/zsh/keybindings.zsh
source ~/.config/zsh/completion.zsh
source ~/.config/zsh/wd.zsh
source ~/.config/zsh/aliases.zsh
source ~/.config/zsh/functions.zsh
source ~/.config/zsh/hooks.zsh
source ~/.config/zsh/fzf.zsh
source ~/.config/zsh/s.zsh

[ -e $HOME/.zshrc_local ] && source $HOME/.zshrc_local
