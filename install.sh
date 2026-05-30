#!/usr/bin/env bash

set -euo pipefail
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
declare -A APPS

APPS[alacritty]="alacritty|$HOME/.config/alacritty"
APPS[awesome]="awesome|$HOME/.config/awesome"
APPS[lf]="lf|$HOME/.config/lf"
APPS[nvim]="nvim|$HOME/.config/nvim"
APPS[sway]="sway|$HOME/.config/sway"
APPS[tmux]="tmux/tmux.conf|$HOME/.tmux.conf"
APPS[xmodmap]="xmodmap/Xmodmap|$HOME/.Xmodmap"
APPS[zsh]="zsh/zshrc|$HOME/.zshrc"

show_supported() {
    echo
    echo "Supported apps:"
    echo

    for app in "${!APPS[@]}"
    do
        echo "  $app"
    done | sort

    echo
}

install_app() {
    local app="$1"

    if [[ -z "${APPS[$app]+x}" ]]; then
        echo
        echo "ERROR:"
        echo "'$app' is not supported Linux."

        show_supported
        exit 1
    fi

    IFS=';' read -ra entries <<< "${APPS[$app]}"

    for entry in "${entries[@]}"
    do
        IFS='|' read -r src dst <<< "$entry"
        src="$DOTFILES_DIR/$src"

        if [[ ! -e "$src" ]]; then
            echo "ERROR: No exists '$src'"
            exit 1
        fi

        mkdir -p "$(dirname "$dst")"
        rm -rf "$dst"
        ln -s "$src" "$dst"
        echo "[OK] $app -> $dst"
    done
}

remove_app() {
    local app="$1"

    if [[ -z "${APPS[$app]+x}" ]]; then
        echo
        echo "ERROR:"
        echo "'$app' is not supported in Linux."

        show_supported
        exit 1
    fi

    IFS=';' read -ra entries <<< "${APPS[$app]}"

    for entry in "${entries[@]}"
    do
        IFS='|' read -r _ dst <<< "$entry"
        rm -rf "$dst"
        echo "[OK] removed -> $dst"
    done
}

case "${1:-}" in
if [[ $# -eq 0 ]]; then
    echo
    echo "Uso:"
    echo "  ./install.sh <app>"
    echo "  ./install.sh all"
    echo "  ./install.sh remove <app>"
    echo "  ./install.sh remove all"

    show_supported

    exit 1
fi

if [[ "$1" == "remove" ]]; then
    [[ $# -lt 2 ]] && {
        echo
        echo "ERROR: falta especificar una aplicación."
        echo
        echo "Uso:"
        echo "  ./install.sh remove <app>"
        echo "  ./install.sh remove all"

        exit 1
    }

    if [[ "$2" == "all" ]]; then
        for app in "${!APPS[@]}"
        do
            remove_app "$app"
        done
    else
        remove_app "$2"
    fi

else
    if [[ "$1" == "all" ]]; then
        for app in "${!APPS[@]}"
        do
            install_app "$app"
        done
    else
        install_app "$1"
    fi
fi
esac
