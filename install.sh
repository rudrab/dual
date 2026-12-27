#!/usr/bin/env bash
set -euo pipefail

DEST="${HOME}/.local/share/icons"
DESKTOP="gnome"
UNINSTALL=0

usage() {
    cat <<EOF
Usage: ./install.sh [options]

Options:
  --dest DIR         Install directory (default: ~/.local/share/icons)
  --desktop NAME     Desktop inherits: gnome, kde, mate, cinnamon, unity, pantheon (default: gnome)
  --uninstall        Remove installed Dual icon themes from DEST
  -h, --help         Show this help
EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --dest)      DEST="$2"; shift 2 ;;
        --desktop)   DESKTOP="$2"; shift 2 ;;
        --uninstall) UNINSTALL=1; shift ;;
        -h|--help)   usage; exit 0 ;;
        *)           echo "Unknown option: $1" >&2; usage >&2; exit 1 ;;
    esac
done

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
THEMES=(Dual Dual-Emerald Dual-Folders Dual-Garnet Dual-Ruby Dual-Sapphire Dual-Turquoise
        Dual-Squircle Dual-Squircle-Emerald Dual-Squircle-Folders Dual-Squircle-Garnet Dual-Squircle-Ruby Dual-Squircle-Sapphire Dual-Squircle-Turquoise)

if [[ "$UNINSTALL" -eq 1 ]]; then
    for t in "${THEMES[@]}"; do
        rm -rf "${DEST:?}/${t}"
    done
    echo "Removed Dual themes from ${DEST}"
    exit 0
fi

mkdir -p "$DEST"

for t in "${THEMES[@]}"; do
    src="${SCRIPT_DIR}/${t}"
    [[ -d "$src" ]] || continue
    rm -rf "${DEST:?}/${t}"
    cp -a "$src" "${DEST}/${t}"
    if [[ ( "$t" == "Dual" || "$t" == "Dual-Squircle" ) && "$DESKTOP" != "gnome" ]]; then
        alt="${DEST}/${t}/index.theme_${DESKTOP}"
        if [[ -f "$alt" ]]; then
            cp -f "$alt" "${DEST}/${t}/index.theme"
        else
            echo "Warning: unknown desktop '${DESKTOP}', keeping default index.theme" >&2
        fi
    fi
    if command -v gtk-update-icon-cache >/dev/null 2>&1; then
        gtk-update-icon-cache -f -q "${DEST}/${t}" || true
    fi
done

echo "Installed Dual themes into ${DEST}"
echo "Enable with: gsettings set org.gnome.desktop.interface icon-theme 'Dual'  (or 'Dual-Squircle')"
