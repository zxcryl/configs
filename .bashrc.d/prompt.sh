#!/usr/bin/env bash

prompt-command() {
	local code=$?

    PROMPT_START=
    PROMPT_USERHOST="\u@\h"
    PROMPT_DIRECTORY="\w"
    PROMPT_GIT_BRANCH=
    PROMPT_END=

	PS1='\
${PROMPT_START@P}\
\
\[\e[0m\]\
\
${PROMPT_HIGHLIGHT:+\[\e[${PROMPT_HIGHLIGHT}m\]}\
${PROMPT_COLOR:+\[\e[${PROMPT_COLOR}m\]}\
\
${PROMPT_CONTAINER}\
\
${PROMPT_USERHOST:+${PROMPT_USERHOST@P}\
\
${PROMPT_SEPARATOR:+\[\e[0m\]}\
${PROMPT_SEPARATOR_COLOR:+\[\e[${PROMPT_SEPARATOR_COLOR}m\]}\
${PROMPT_SEPARATOR@P}\
${PROMPT_SEPARATOR_COLOR:+\[\e[0m\]}\
\
${PROMPT_HIGHLIGHT:+\[\e[${PROMPT_HIGHLIGHT}m\]}\
${PROMPT_COLOR:+\[\e[${PROMPT_COLOR}m\]}}\
\
${PROMPT_DIR_COLOR:+\[\e[${PROMPT_DIR_COLOR}m\]}\
${PROMPT_DIRECTORY@P}\
\
${PROMPT_GIT_BRANCH:+\
${PROMPT_SEPARATOR:+\[\e[0m\]}\
${PROMPT_SEPARATOR_COLOR:+\[\e[${PROMPT_SEPARATOR_COLOR}m\]}\
${PROMPT_SEPARATOR@P}\
${PROMPT_SEPARATOR_COLOR:+\[\e[0m\]}\
\
${PROMPT_GIT_BRANCH_COLOR:+\[\e[${PROMPT_GIT_BRANCH_COLOR}m\]}\
(${PROMPT_GIT_BRANCH@P})\
${PROMPT_GIT_BRANCH_COLOR:+\[\e[0m\]}\
}\
\
\[\e[0m\]\
${PROMPT_END@P}\
\$\
${PROMPT_END:+\[\e[0m\]}\
 '

	if [[ $code != 0 ]]; then
		PROMPT_END="\[\e[31m\] ($code) \[\e[0m\]"
	fi

	case $PWD in
		/var/home/zac*)
			PROMPT_DIRECTORY="~${PWD#/var/home/zac}"
			;;
	esac

    # If in git repository
    local gitdir="$(git rev-parse --show-toplevel 2>/dev/null)"
    if [[ -n $gitdir ]]; then
        PROMPT_GIT_USER="$(git config --get user.email)"
        PROMPT_GIT_USER="${PROMPT_GIT_USER%%@*}"

        PROMPT_GIT_REPOS="$(git config --get remote.origin.url)"
        PROMPT_GIT_REPOS="${PROMPT_GIT_REPOS##*/}"
        PROMPT_GIT_REPOS="${PROMPT_GIT_REPOS%.git}"
        if [[ -z $PROMPT_GIT_REPOS ]]; then
            PROMPT_GIT_REPOS=$(basename $(git rev-parse --show-toplevel))
        fi

        PROMPT_GIT_BRANCH="$(git branch --show-current)"
        local linkpath=$(realpath .)
        PROMPT_GIT_SUBDIR="${linkpath#$gitdir}"

        # Extra char for relation to remote
        local count=$(git rev-list --count --left-right origin"${PROMPT_GIT_BRANCH:+"/$PROMPT_GIT_BRANCH"}"...HEAD 2>/dev/null)
        case $count in
            "")
                p=     ;;
            "0	0")
                p="="  ;;
            "0	"*)
                p=">${count#0	}"  ;;
            *"	0")
                p="${count%	0}<"  ;;
            *)
                p="${count%*	}<>${count#	*}" ;;
        esac
        PROMPT_GIT_BRANCH="${p}${PROMPT_GIT_BRANCH}"

        # Suffix for state of files - unstaged, staged, added, stashed
        local w= i= s= u= p=
        git ls-files --others --exclude-standard --directory --no-empty-directory --error-unmatch -- ':/*' >/dev/null 2>/dev/null && u="%"
        git rev-parse --verify --quiet refs/stash >/dev/null && s="$"
        git diff --no-ext-diff --quiet || w="*"
        git diff --no-ext-diff --cached --quiet || i="+"
        PROMPT_GIT_BRANCH+="${u}${s}${w}${i}"

        # If in development directory
        if [[ $PWD == *"/git/"* ]]; then
            PS1='\
${PROMPT_HIGHLIGHT:+\[\e[${PROMPT_HIGHLIGHT}m\]}\
${PROMPT_COLOR:+\[\e[${PROMPT_COLOR}m\]}\
${PROMPT_GIT_USER@P}\
${PROMPT_SEPARATOR:+\[\e[0m\]}\
${PROMPT_SEPARATOR_COLOR:+\[\e[${PROMPT_SEPARATOR_COLOR}m\]}\
@\
${PROMPT_SEPARATOR_COLOR:+\[\e[0m\]}\
\
${PROMPT_HIGHLIGHT:+\[\e[${PROMPT_HIGHLIGHT}m\]}\
${PROMPT_COLOR:+\[\e[${PROMPT_COLOR}m\]}\
${PROMPT_DIR_COLOR:+\[\e[${PROMPT_DIR_COLOR}m\]}\
${PROMPT_GIT_REPOS@P}${PROMPT_GIT_SUBDIR@P}\
${PROMPT_DIR_COLOR:+\[\e[0m\]}\
\
${PROMPT_SEPARATOR:+\[\e[0m\]}\
${PROMPT_SEPARATOR_COLOR:+\[\e[${PROMPT_SEPARATOR_COLOR}m\]}\
${PROMPT_SEPARATOR@P}\
${PROMPT_SEPARATOR_COLOR:+\[\e[0m\]}\
\
${PROMPT_GIT_BRANCH_COLOR:+\[\e[${PROMPT_GIT_BRANCH_COLOR}m\]}\
(${PROMPT_GIT_BRANCH@P})\
${PROMPT_GIT_BRANCH_COLOR:+\[\e[0m\]}\
\
\
\[\e[0m\]\
${PROMPT_END@P}\
\$\
${PROMPT_END:+\[\e[0m\]}\
 '
        fi
    fi

}

PROMPT_SEPARATOR=':'
PROMPT_COLOR='1;32'
PROMPT_DIR_COLOR='34'
PROMPT_GIT_BRANCH_COLOR='31'
PROMPT_COMMAND=prompt-command
