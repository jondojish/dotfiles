# Profile startup with: ZPROF=1 zsh -lic exit
if [[ $ZPROF == 1 ]]; then
    zmodload zsh/zprof
fi

# Instant Prompt redirects stdin while .zshrc loads. Remember the original tty for fzf.
[[ -t 0 ]] && _fzf_tty=1
# To switch back, comment out this block and uncomment Oh My Posh below.
_p10k_theme="${HOMEBREW_PREFIX:-/opt/homebrew}/share/powerlevel10k/powerlevel10k.zsh-theme"
if [[ $TERM_PROGRAM != Apple_Terminal && -r $_p10k_theme ]]; then
    _instant_prompt="${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
    [[ -r $_instant_prompt ]] && source "$_instant_prompt"
    unset _instant_prompt
    source "${${(%):-%x}:A:h}/.p10k.zsh"
    source "$_p10k_theme"
fi
unset _p10k_theme

# Oh My Posh
# if [ "$TERM_PROGRAM" != "Apple_Terminal" ]; then
#     eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/ohmyposh.json)"
# fi

# Native zsh history, navigation and completion.
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=10000
setopt share_history extended_history hist_ignore_dups hist_ignore_space hist_verify
setopt auto_cd auto_pushd pushd_ignore_dups complete_in_word
bindkey -e
autoload -Uz compinit
compinit -i -d "${ZDOTDIR:-$HOME}/.zcompdump-$ZSH_VERSION"
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' menu select

# macOS ls uses BSD colors when writing to a terminal.
export CLICOLOR=1
export LSCOLORS=Gxfxcxdxbxegedabagacad

# User configuration

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='mvim'
fi

# kitty ssh fix
[[ "$TERM" == "xterm-kitty" ]] && alias ssh="TERM=xterm-256color ssh"

# kitty cat images
alias icat="kitten icat"

alias grass='/Applications/GRASS-8.4.app/Contents/Resources/bin/grass'
export GISBASE="/Applications/GRASS-8.4.app/Contents/Resources"

# Rebuild pyenv shims only when a version or its executables have changed.
export PYENV_ROOT="$HOME/.pyenv"
typeset -U path
path=("$PYENV_ROOT/shims" "$PYENV_ROOT/bin" $path)
() {
    local dir
    for dir in "$PYENV_ROOT"/versions(N/) "$PYENV_ROOT"/versions/*/bin(N/); do
        if [[ "$dir" -nt "$PYENV_ROOT/shims" ]]; then
            command pyenv rehash
            break
        fi
    done
}
export CFLAGS="-I/opt/homebrew/opt/openssl/include"
export LDFLAGS="-L/opt/homebrew/opt/openssl/lib"

# NOTE: FZF
# Set up fzf key bindings and fuzzy completion
if [[ $_fzf_tty == 1 && -o zle ]]; then
    if [[ -f ~/.fzf.zsh ]]; then
        source ~/.fzf.zsh
    else
        eval "$(fzf --zsh)"
    fi
fi
unset _fzf_tty

export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git "
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"


export FZF_DEFAULT_OPTS="--height 50% --layout=default --border --color=hl:#2dd4bf"

# Setup fzf previews
export FZF_CTRL_T_OPTS="--preview 'bat --color=always -n --line-range :500 {}'"
export FZF_ALT_C_OPTS="--preview 'CLICOLOR_FORCE=1 /bin/ls -GA1 {} | head -200'"

# search for any subdir in ~/Developer with a depth of one and cd into it
function dev() {
    local dir=$(find ~/Developer -mindepth 1 -maxdepth 1 -type d | fzf)
    if [ -n "$dir" ]; then
        cd "$dir" 
    fi
}


# Script to list recent files and open nvim using fzf
# set to an alias nlof in .zshrc

list_oldfiles() {
    # Get the oldfiles list from Neovim
    local oldfiles=($(nvim -u NONE --headless +'lua io.write(table.concat(vim.v.oldfiles, "\n") .. "\n")' +qa))
    # Filter invalid paths or files not found
    local valid_files=()
    for file in "${oldfiles[@]}"; do
        if [[ -f "$file" ]]; then
            valid_files+=("$file")
        fi
    done
    # Use fzf to select from valid files
    local files=($(printf "%s\n" "${valid_files[@]}" | \
        grep -v '\[.*' | \
        fzf --multi \
        --preview 'bat -n --color=always --line-range=:500 {} 2>/dev/null || echo "Error previewing file"' \
        --height=70% \
        --layout=default))

  # Open selected files in Neovim and cd to the directory of the file
    if [[ ${#files[@]} -gt 0 ]]; then
        # Get the directory of the first selected file
        local dir=$(dirname "${files[1]}")
        # Change to that directory
        cd "$dir"
        # Open all selected files in Neovim
        nvim "${files[@]}"
    fi
}

alias nv=list_oldfiles
alias a="source ./venv/bin/activate"



# Latex (mactex no gui)
export PATH="/usr/local/texlive/2025/bin/universal-darwin:$PATH"


export NVM_DIR="$HOME/.nvm"
if [[ -s "$NVM_DIR/nvm.sh" ]]; then
    # Follow local aliases (e.g. default -> lts/* -> lts/jod -> v22.20.0).
    # Let NVM handle ranges and anything that needs version resolution.
    () {
        local version=default
        repeat 5; do
            [[ -f "$NVM_DIR/alias/$version" ]] || break
            version=$(<"$NVM_DIR/alias/$version")
        done
        local prefix="$NVM_DIR/versions/node/$version"
        if [[ $version == v<->.<->.<-> && -x "$prefix/bin/node" ]]; then
            export NVM_BIN="$prefix/bin" NVM_INC="$prefix/include/node"
            path=("$NVM_BIN" ${path:#$NVM_DIR/versions/node/*/bin})
            # Node and global tools are ready now. Load the manager on demand.
            nvm() {
                unfunction nvm
                source "$NVM_DIR/nvm.sh" --no-use || return
                nvm "$@"
            }
            # NVM's completion script calls nvm_ls for installed versions.
            nvm_ls() {
                unfunction nvm_ls
                source "$NVM_DIR/nvm.sh" --no-use || return
                nvm_ls "$@"
            }
        else
            source "$NVM_DIR/nvm.sh"
        fi
    }
    [[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
fi

# Prefer user-installed Corretto bundles, then system-wide installations.
for version in 21 25; do
    jdk="/Library/Java/JavaVirtualMachines/amazon-corretto-$version.jdk/Contents/Home"
    [[ -x "$HOME$jdk/bin/java" ]] && jdk="$HOME$jdk"
    export "JAVA_${version}_HOME=$jdk"
done
unset version jdk

export JAVA_HOME="$JAVA_21_HOME"
alias java21='export JAVA_HOME="$JAVA_21_HOME"'
alias java25='export JAVA_HOME="$JAVA_25_HOME"'

if [[ $ZPROF == 1 ]]; then
    zprof
fi
