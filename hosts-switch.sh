#!/usr/bin/env bash
set -eu
quiet=false
[[ ${1:-} == -q ]] && quiet=true
old=${HOSTS_OLD:-/etc/hosts}
new=${HOSTS_NEW:-/etc/hosts.active}
cp "$new" "$old"
active=$(grep -Ec '^[^#[:space:]]' "$new" || true)
commented=$(grep -Ec '^#[^!]' "$new" || true)
$quiet || printf 'active=%s commented=%s\n' "$active" "$commented"