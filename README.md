## Setup
- clone repo into ~/dotfiles
- cd into `~/dotfiles`
- run `stow .` to symlink all folders and files
    - or run `stow <path/to/folder-or-file>` to symlink the desired folder or file
    - Note: `stow -D .` will remove all symlinks

## Prerequisites

### Dotfiles
- install stow `brew install stow`

### Nvim
- install neovim `brew install neovim`
- install ripgrep `brew install ripgrep`

### Kitty
- install kitty `brew install --cask kitty`

### Zsh 
- macOS uses native zsh completion, history and BSD `ls` colors
- Install Powerlevel10k with `brew install powerlevel10k`. Load Homebrew's `brew shellenv` in `~/.zprofile` so Zsh can find the theme via `$HOMEBREW_PREFIX`.
- Edit `.p10k.zsh` to customize the prompt. Instant Prompt starts on subsequent shell launches. Apple Terminal keeps its default prompt.
- To restore Oh My Posh, comment out the Powerlevel10k block in `.zshrc`, uncomment the Oh My Posh block and start a new shell. The original theme is in `.config/ohmyposh/ohmyposh.json`. If needed, install it with `brew install jandedobbeleer/oh-my-posh/oh-my-posh`.

### fzf + fd + bat
- `brew install fzf fd bat`

### Java
- Install Amazon Corretto 21 and 25 under `~/Library/Java/JavaVirtualMachines` or `/Library/Java/JavaVirtualMachines`.
- New shells default to Java 21. Run `java25` or `java21` to switch `JAVA_HOME` in the current shell.

### Aerospace
- install aerospace `brew install --cask aerospace`
- Enable: System Settings > Desktop & Dock > Group windows by application
    - makes mission control work properly

### Font
- install Jetbrains Mono Nerd Font `brew install --cask font-jetbrains-mono-nerd-font`

### Tmux
- install tmux `brew install tmux`
- install tpm
    - install tpm `git clone https://github.com/tmux-plugins/tpm ~/.config/plugins/tpm`
    - press `prefix + I` to install plugins

### Misc
- install lazygit `brew install lazygit`
- install pyenv `brew install pyenv`
    - install python versions `pyenv install 3.9.6`
    - set global python version `pyenv global 3.9.6`
- install raycast `brew install --cask raycast`
    - install karabiner-elements `brew install --cask karabiner-elements`
