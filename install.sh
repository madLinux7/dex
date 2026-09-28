#!/bin/sh

set -eu

release_url=https://github.com/madLinux7/dex/releases/latest/download/dex
install_dir=${INSTALL_DIR:-"${HOME:?HOME must be set when INSTALL_DIR is unset}/.local/bin"}

mkdir -p "$install_dir"
install_dir=$(cd "$install_dir" && pwd -P)
temporary_file=$(mktemp "$install_dir/.dex.XXXXXXXX")
trap 'rm -f "$temporary_file"' 0
trap 'exit 1' HUP INT TERM

curl -fsSL "$release_url" -o "$temporary_file"
bash -n "$temporary_file"
chmod 755 "$temporary_file"
mv -f "$temporary_file" "$install_dir/dex"

printf 'Installed dex to %s\n' "$install_dir/dex"
case ":${PATH:-}:" in
    *":$install_dir:"*) ;;
    *) printf 'Warning: %s is not in PATH. Add it to use dex directly.\n' "$install_dir" >&2 ;;
esac
