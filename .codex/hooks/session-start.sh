#!/bin/bash
# SessionStart accepts plain stdout as context. Do not echo the event payload.
export LC_ALL=C
export GIT_NO_LAZY_FETCH=1 GIT_ALLOW_PROTOCOL=

branch="indisponível"
changes="indisponíveis"
if [[ $(git rev-parse --is-inside-work-tree 2>/dev/null) == true ]]; then
    if name=$(git symbolic-ref --quiet --short HEAD 2>/dev/null); then
        # Only ordinary branch labels; never print paths, diagnostics or file names.
        branch="nome omitido"
        if [[ $name =~ ^[a-zA-Z0-9][a-zA-Z0-9._/-]{0,79}$ ]]; then
            branch=$name
        fi
    else
        branch="HEAD destacado"
    fi

    # Do not run configured clean/process filters or a filesystem monitor.
    git config --name-only --get-regexp '^filter\.' >/dev/null 2>&1
    if [[ $? == 1 ]] && status=$(git --no-optional-locks -c core.fsmonitor=false \
        status --porcelain=v1 --untracked-files=normal --ignore-submodules=dirty 2>/dev/null); then
        changes="não"
        if [[ -n $status ]]; then
            changes="sim"
        fi
    fi
fi

venv="ausente"
version="indisponível"
if [[ -d .venv ]]; then
    venv="presente"
    # Read only the recorded version; do not launch executables from the workspace.
    if [[ -f .venv/pyvenv.cfg && -r .venv/pyvenv.cfg ]]; then
        while IFS= read -r line; do
            if [[ $line =~ ^version[[:space:]]*=[[:space:]]*([0-9]+\.[0-9]+\.[0-9]+)$ ]]; then
                version="${BASH_REMATCH[1]} (.venv, metadados)"
                break
            fi
        done < .venv/pyvenv.cfg
    fi
fi
if [[ $version == "indisponível" ]] &&
    detected=$(python3 -I -S -B --version 2>/dev/null) &&
    [[ $detected =~ ^Python\ ([0-9]+\.[0-9]+\.[0-9]+([a-z]+[0-9]+)?)$ ]]; then
    version="${BASH_REMATCH[1]} (python3 do ambiente)"
fi

printf 'FluteOMR — branch: %s; alterações locais: %s; .venv: %s; Python: %s.\n' \
    "$branch" "$changes" "$venv" "$version"
