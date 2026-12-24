#!/usr/bin/env bash
# Copies each product's docs/ folder into content/<product>/. The copies are not committed.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
dbrelay="${DBRELAY_DIR:-$root/repos/dbrelay}"
onceguard="${ONCEGUARD_DIR:-$root/repos/onceguard}"
hookshield="${HOOKSHIELD_DIR:-$root/repos/hookshield}"

copy_docs() {
    local src="$1"
    local dest="$2"
    if [ ! -d "$src/docs" ]; then
        echo "error: $src/docs not found" >&2
        exit 1
    fi
    rm -rf "$dest"
    mkdir -p "$dest"
    cp -R "$src/docs/." "$dest/"
}

copy_docs "$dbrelay" "$root/content/dbrelay"
copy_docs "$onceguard" "$root/content/onceguard"
copy_docs "$hookshield" "$root/content/hookshield"

echo "Prepared content for DbRelay, OnceGuard and HookShield."
