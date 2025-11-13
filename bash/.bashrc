
git_branch() {
    git rev-parse --abbrev-ref HEAD 2>/dev/null | tr -d '\n'
}

update_prompt() {
    local user="👤\u"
    local host="@\h"
    local time="(\T)"
    local art="\[\033[1;33m\]✶\[\033[1;37m\]━\[\033[1;35m\]⊂\[\033[1;37m\](\[\033[1;33m\]𓂀\[\033[1;37m]_\[\033[1;33m\]𓂀 \[\033[1;37m\]𓊃)\[\033[0m\]"

    # Show Git info if inside repo
    if git rev-parse --is-inside-work-tree &>/dev/null; then
        local repo_name="$(basename "$(git rev-parse --show-toplevel 2>/dev/null)")"
        local rel_path="$(git rev-parse --show-prefix 2>/dev/null | sed 's:/$::')"
        if [[ -n $rel_path ]]; then
            dir="🧬${repo_name}/${rel_path}"
        else
            dir="🧬${repo_name}"
        fi
    else
        dir="📁\w"
    fi

    # Generate filler to roughly center the prompt
    local term_width=$(tput cols 2>/dev/null || echo 80)
    local filler="$(printf '%*s' $((term_width / 4)) '' | tr ' ' '⋅')"

    # Git branch line
    local branch_name="$(git_branch)"
    local branch=""
    if [[ -n $branch_name ]]; then
        branch="\n\[\033[1;35m\]├─(\[\033[1;32m\]🌳$branch_name\[\033[1;35m\])\[\033[0m\]"
    fi

    PS1="\n\[\033[1;35m\]┌─(\[\033[1;37m\]$user\[\033[1;34m\]$host\[\033[1;35m\]) $filler\[\033[1;33m\]$time$filler\[\033[1;34m\]$art\[\033[0m\]"
    PS1+="\n\[\033[1;35m\]├─(\[\033[1;37m\]$dir\[\033[1;35m\]) $branch"
    PS1+="\n\[\033[1;35m\]└─\[\033[35m\](\[\033[1;37m\] ._.\[\033[35m\])⊃\[\033[1;37m\]━ \[\033[1;33m\]⛥ ⌒*ﾟ.\[\033[1;37m\]❉・..\$ \[\033[0m\]"
}

PROMPT_COMMAND='update_prompt'
