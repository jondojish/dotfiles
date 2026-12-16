# Single-line prompt matching .config/ohmyposh/ohmyposh.json.
typeset -g POWERLEVEL9K_DISABLE_CONFIGURATION_WIZARD=true
typeset -g POWERLEVEL9K_INSTANT_PROMPT=verbose
typeset -ga POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(virtualenv dir vcs arrow)
typeset -ga POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS=()
typeset -g POWERLEVEL9K_BACKGROUND=
typeset -g POWERLEVEL9K_LEFT_{LEFT,RIGHT}_WHITESPACE=
typeset -g POWERLEVEL9K_LEFT_{SUBSEGMENT,SEGMENT}_SEPARATOR=' '
typeset -g POWERLEVEL9K_{DIR,VCS,VIRTUALENV}_VISUAL_IDENTIFIER_EXPANSION=

typeset -g POWERLEVEL9K_DIR_FOREGROUND='#F5C2E7'
typeset -g POWERLEVEL9K_SHORTEN_STRATEGY=truncate_to_first_and_last
typeset -g POWERLEVEL9K_SHORTEN_DIR_LENGTH=1
typeset -g POWERLEVEL9K_SHORTEN_DELIMITER='....'

# Put the environment name before the cached Python version.
typeset -g POWERLEVEL9K_VIRTUALENV_FOREGROUND='#ACB0BE'
typeset -g POWERLEVEL9K_VIRTUALENV_SHOW_PYTHON_VERSION=true
typeset -ga POWERLEVEL9K_VIRTUALENV_GENERIC_NAMES=()
typeset -g POWERLEVEL9K_VIRTUALENV_{LEFT,RIGHT}_DELIMITER=
typeset -g POWERLEVEL9K_VIRTUALENV_CONTENT_EXPANSION='(${P9K_CONTENT#* } - ${P9K_CONTENT%% *})'

typeset -ga POWERLEVEL9K_VCS_BACKENDS=(git)
typeset -g POWERLEVEL9K_VCS_FOREGROUND='#B4BEFE'
typeset -g POWERLEVEL9K_VCS_DISABLE_GITSTATUS_FORMATTING=true

# Called by the VCS segment when gitstatus updates.
function dotfiles_git_format() {
    emulate -L zsh
    typeset -g dotfiles_git_label=$P9K_CONTENT
    [[ -z $P9K_CONTENT ]] || return 0
    local icon= ref=$VCS_STATUS_LOCAL_BRANCH
    if [[ -z $VCS_STATUS_COMMIT ]]; then
        icon=
    elif [[ -z $ref && -n $VCS_STATUS_TAG ]]; then
        icon= ref=$VCS_STATUS_TAG
    elif [[ -z $ref ]]; then
        icon= ref=$VCS_STATUS_COMMIT[1,8]
    fi
    case $VCS_STATUS_ACTION in
        merge*)       icon= ;;
        rebase*)      icon= ;;
        cherry-pick*) icon= ;;
        revert*)      icon= ;;
    esac
    dotfiles_git_label="$icon ${ref//\%/%%}"
    if (( VCS_STATUS_NUM_STAGED + VCS_STATUS_NUM_UNSTAGED + VCS_STATUS_NUM_UNTRACKED + VCS_STATUS_NUM_CONFLICTED > 0 )); then
        dotfiles_git_label+='*'
    fi
    if (( VCS_STATUS_COMMITS_BEHIND || VCS_STATUS_COMMITS_AHEAD )); then
        dotfiles_git_label+=' %F{cyan}'
        (( VCS_STATUS_COMMITS_BEHIND )) && dotfiles_git_label+='⇣'
        (( VCS_STATUS_COMMITS_AHEAD )) && dotfiles_git_label+='⇡'
    fi
    return 0
}
functions -M dotfiles_git_format 0 0
typeset -g POWERLEVEL9K_VCS_CONTENT_EXPANSION='${$((dotfiles_git_format()))+${dotfiles_git_label}}'
typeset -g POWERLEVEL9K_VCS_LOADING_CONTENT_EXPANSION=$POWERLEVEL9K_VCS_CONTENT_EXPANSION

function prompt_arrow() { p10k segment -f '#ACB0BE' -t '' }
function instant_prompt_arrow() { prompt_arrow }
