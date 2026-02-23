#!/usr/bin/env bash

KEY="ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBnMcNRGCIpp9NKP7jyg/4i7zkp5DN6cYu2sQ25NBxYe Mitch@Arch"
echo "$KEY"
AUTH_KEYS="$HOME/.ssh/authorized_keys"

mkdir -p "$HOME/.ssh"
touch "$AUTH_KEYS"

grep -qxF "$KEY" "$AUTH_KEYS" || echo "$KEY" >> "$AUTH_KEYS"

chmod 700 "$HOME/.ssh"
chmod 600 "$AUTH_KEYS"

echo "Key installed ✔"
