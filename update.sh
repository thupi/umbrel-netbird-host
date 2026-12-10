#!/usr/bin/env bash
# Usage: ./update.sh <version> [digest]
# Example: ./update.sh 0.86.0 sha256:abc...
# Sets the NetBird image and the app version. The GitHub Action calls this for you.
set -euo pipefail
cd "$(dirname "$0")/nbhost-netbird"

v="$1"
ref="$v${2:+@$2}"

sed -i -E "s#(image: ghcr\.io/netbirdio/netbird:)[^[:space:]]+#\1$ref#" docker-compose.yml
sed -i -E "s#^version: .*#version: \"$v\"#" umbrel-app.yml
sed -i -E "/^releaseNotes:/{n;s#^  .*#  NetBird $v. Changes: https://github.com/netbirdio/netbird/releases/tag/v$v#}" umbrel-app.yml

grep -n "netbirdio/netbird:" docker-compose.yml
grep -n -A1 "^version:\|^releaseNotes:" umbrel-app.yml
