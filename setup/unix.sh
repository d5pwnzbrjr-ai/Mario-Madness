#!/bin/sh

# ============================================================
# Mario Madness - macOS / Linux Dependency Installer
# ============================================================

set -eu

# ------------------------------------------------------------
# Logging
# ------------------------------------------------------------

info() {
    printf '\n[INFO] %s\n' "$*"
}

success() {
    printf '[SUCCESS] %s\n' "$*"
}

error() {
    printf '[ERROR] %s\n' "$*" >&2
}

die() {
    error "$*"
    exit 1
}

# ------------------------------------------------------------
# Error handling
# ------------------------------------------------------------

install_lib() {
    info "Installing $*"

    if haxelib install "$*" --quiet; then
        success "Installed $*"
    else
        die "Failed to install $*"
    fi
}

install_git() {
    name=$1
    shift

    info "Installing Git dependency: $name"

    if haxelib git "$name" "$@"; then
        success "Installed $name"
    else
        die "Failed to install Git dependency: $name"
    fi
}

select_lib() {
    name=$1
    version=$2

    info "Selecting $name $version"

    if haxelib set "$name" "$version"; then
        success "Selected $name $version"
    else
        die "Failed to select $name $version"
    fi
}

# ------------------------------------------------------------
# Locate repository
# ------------------------------------------------------------

SCRIPT_DIR=$(
    CDPATH= cd -- "$(dirname -- "$0")" && pwd -P
) || die "Cannot locate script directory."

PROJECT_ROOT=$(
    CDPATH= cd -- "$SCRIPT_DIR/.." && pwd -P
) || die "Cannot locate repository root."

cd "$PROJECT_ROOT" || die "Cannot enter repository."

info "Repository: $PROJECT_ROOT"

# ------------------------------------------------------------
# Prerequisite checks
# ------------------------------------------------------------

for command_name in haxe haxelib git; do
    if ! command -v "$command_name" >/dev/null 2>&1; then
        die "Required command not found: $command_name"
    fi
done

info "Haxe version:"
haxe --version || die "Haxe is not working."

info "Git version:"
git --version || die "Git is not working."

# ------------------------------------------------------------
# Haxelib repository setup
# ------------------------------------------------------------

# Respect an existing Haxelib configuration.
# Only initialize a repository if none is configured.

if ! haxelib config >/dev/null 2>&1; then

    HAXELIB_DIR="${HAXELIB_PATH:-$HOME/haxelib}"

    info "Initializing Haxelib repository: $HAXELIB_DIR"

    mkdir -p "$HAXELIB_DIR" ||
        die "Cannot create Haxelib directory."

    haxelib setup "$HAXELIB_DIR" ||
        die "Haxelib setup failed."

else
    info "Using existing Haxelib repository."
    haxelib config
fi

# ------------------------------------------------------------
# Standard dependencies
# ------------------------------------------------------------

info "Installing standard dependencies..."

install_lib flixel 5.6.1
install_lib flixel-addons 3.2.2
install_lib flixel-tools 1.5.1
install_lib flixel-ui

install_lib hscript-iris 1.1.3
install_lib tjson 1.4.0
install_lib hxdiscord_rpc 1.2.4

install_lib hxvlc 2.0.1 --skip-dependencies

install_lib lime 8.1.2
install_lib openfl 9.3.3
install_lib hxcodec 2.6.1
install_lib hscript

# ------------------------------------------------------------
# Git dependencies
# ------------------------------------------------------------

info "Installing Git dependencies..."

install_git flxanimate \
    https://github.com/Dot-Stuff/flxanimate \
    768740a56b26aa0c072720e0d1236b94afe68e3e

install_git linc_luajit \
    https://github.com/superpowers04/linc_luajit \
    1906c4a96f6bb6df66562b3f24c62f4c5bba14a7

install_git funkin.vis \
    https://github.com/FunkinCrew/funkVis \
    22b1ce089dd924f15cdc4632397ef3504d464e90

install_git grig.audio \
    https://gitlab.com/haxe-grig/grig.audio.git \
    cbf91e2180fd2e374924fe74844086aab7891666

install_git hscript-ex \
    https://github.com/ianharrigan/hscript-ex

install_git discord_rpc \
    https://github.com/Aidan63/linc_discord-rpc

install_git hxvm-luajit \
    https://github.com/nebulazorua/hxvm-luajit

install_git faxe \
    https://github.com/uhrobots/faxe

install_git polymod \
    https://github.com/larsiusprime/polymod.git

# ------------------------------------------------------------
# Select pinned versions
# ------------------------------------------------------------

info "Selecting pinned library versions..."

select_lib flixel 5.6.1
select_lib flixel-addons 3.2.2
select_lib flixel-tools 1.5.1

select_lib hscript-iris 1.1.3
select_lib tjson 1.4.0
select_lib hxdiscord_rpc 1.2.4

select_lib hxvlc 2.0.1

select_lib lime 8.1.2
select_lib openfl 9.3.3
select_lib hxcodec 2.6.1

# ------------------------------------------------------------
# Verification
# ------------------------------------------------------------

info "Installed libraries:"

haxelib list ||
    die "Failed to retrieve installed libraries."

info "Verifying library paths..."

for library in flixel lime openfl hxcodec; do

    if haxelib path "$library"; then
        success "Verified $library"
    else
        die "Library verification failed: $library"
    fi

done

# ------------------------------------------------------------
# Finished
# ------------------------------------------------------------

printf '\n'
printf '============================================================\n'
printf ' Mario Madness - Dependency Setup Complete\n'
printf '============================================================\n'

success "All requested dependencies installed successfully."

exit 0
