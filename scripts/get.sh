#!/bin/sh
# Get MUIOGO-AI on macOS or Linux with one line, in a terminal:
#
#   curl -fsSL https://raw.githubusercontent.com/EAPD-DRB/MUIOGO-AI/main/scripts/get.sh | sh
#
# It makes sure git is there (on macOS it opens Apple's installer for the developer tools and
# waits for you to click Install), puts MUIOGO-AI in your home folder (or updates it), and runs
# the installer. With no options it sets up the Philippines; options go after `sh -s --`, e.g.
#   curl -fsSL .../get.sh | sh -s -- --country PHL,ETH
set -u

REPO="${MUIOGO_AI_REPO:-https://github.com/EAPD-DRB/MUIOGO-AI.git}"
BRANCH="${MUIOGO_AI_BRANCH:-main}"
TARGET="$HOME/MUIOGO-AI"
SHOWN="~/MUIOGO-AI"

DOTS="...................................................."
line() { printf '  %s %s ' "$1" "$(printf '%s' "$DOTS" | cut -c1-$((52 - ${#1})))"; }
fail() { printf 'FAILED\n\n  What went wrong: %s\n' "$1"; [ $# -gt 1 ] && printf '  %s\n' "$2"; exit 1; }

echo
echo "  Getting MUIOGO-AI"
echo

# -- 1. git ------------------------------------------------------------------------------
line "git"
case "$(uname -s)" in
    Darwin)
        # /usr/bin/git exists even without the developer tools (it only offers to install
        # them), so ask whether the tools are there rather than whether `git` is.
        if xcode-select -p >/dev/null 2>&1 && git --version >/dev/null 2>&1; then
            echo "found"
        else
            echo "needed"
            echo
            echo "  macOS asks to install its developer tools, which include git."
            echo "  In the window that opens, click Install (it takes a few minutes); this waits for it."
            xcode-select --install >/dev/null 2>&1 || true
            waited=0
            until xcode-select -p >/dev/null 2>&1 && git --version >/dev/null 2>&1; do
                sleep 10
                waited=$((waited + 10))
                if [ "$waited" -ge 3600 ]; then
                    line "git"
                    fail "the developer tools were not installed within an hour." \
                         "Install them with: xcode-select --install   then paste the same line again."
                fi
            done
            line "git"
            echo "installed"
        fi
        ;;
    *)
        if git --version >/dev/null 2>&1; then
            echo "found"
        else
            hint="sudo apt install git   (Debian, Ubuntu)   or   sudo dnf install git   (Fedora)"
            fail "git is not installed, and installing it needs your password." \
                 "Install it with: $hint   then paste the same line again."
        fi
        ;;
esac

# -- 2. MUIOGO-AI ------------------------------------------------------------------------
line "MUIOGO-AI"
if [ -d "$TARGET/.git" ]; then
    if git -C "$TARGET" pull --ff-only --quiet >/dev/null 2>&1; then
        echo "up to date ($SHOWN)"
    else
        echo "kept as it is"
        echo "       note: $SHOWN has changes of its own, so it was not updated."
    fi
elif [ -e "$TARGET" ]; then
    fail "$TARGET already exists and is not a copy of MUIOGO-AI." "Move or rename it, then paste the same line again."
else
    git clone --quiet --branch "$BRANCH" "$REPO" "$TARGET" >/dev/null 2>&1 \
        || fail "could not download MUIOGO-AI from $REPO." "Check the internet connection, then paste the same line again."
    echo "downloaded ($SHOWN)"
fi

# -- 3. the installer --------------------------------------------------------------------
# Under `curl | sh` the terminal is not this script's input; the installer asks its
# questions on the terminal itself.
if [ $# -eq 0 ]; then
    set -- --country PHL
fi
exec sh "$TARGET/scripts/install.sh" "$@"
